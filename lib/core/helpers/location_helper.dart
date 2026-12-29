import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

// What the phone knows about a point on the map
class PlaceInfo {
  final String? name;
  final String? city;
  final String? area;
  const PlaceInfo({this.name, this.city, this.area});

  // What Google calls a street that has no name
  static const _unnamed = {'Unnamed Road', 'طريق بدون اسم'};

  factory PlaceInfo.fromPlacemark(Placemark place) {
    String? known(String? text) =>
        text == null || text.trim().isEmpty || _unnamed.contains(text.trim())
        ? null
        : text.trim();
    final city =
        known(place.locality) ??
        known(place.subAdministrativeArea) ??
        known(place.administrativeArea);
    final area = known(place.subLocality);
    // A set, because small places repeat the same name
    final parts = {
      ?known(place.thoroughfare),
      ?area,
      ?city,
      ?known(place.administrativeArea),
    };
    return PlaceInfo(
      name: parts.isEmpty ? null : parts.join('، '),
      city: city,
      area: area == city ? null : area,
    );
  }
}

class LocationHelper {
  static const _timeLimit = Duration(seconds: 20);

  // Where the phone is now, or the reason it can't be read
  static Future<Either<String, Position>> current() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return Left('The phone location is off. Turn it on and try again'.tr());
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied) {
        return Left('The app needs your permission to read the location'.tr());
      }
      if (permission == LocationPermission.deniedForever) {
        return Left('Allow the location from the phone settings'.tr());
      }
      return Right(await _position());
    } on TimeoutException {
      // A place from a few minutes ago is still right, an older one may not be
      final last = await Geolocator.getLastKnownPosition();
      if (last != null &&
          DateTime.now().difference(last.timestamp).inMinutes < 5) {
        return Right(last);
      }
      return Left(
        "The phone hasn't found its place yet. Go near a window and try again"
            .tr(),
      );
    } on MissingPluginException {
      // The package was added after this copy was installed: hot restart
      // brings the Dart code only, so it needs "flutter run" again
      return Left('Stop the app and install it again to use the location'.tr());
    } catch (error) {
      debugPrint('LocationHelper: $error');
      return Left("The location couldn't be read, try again".tr());
    }
  }

  // The name of a point, from the phone's own service, so it needs no key.
  // Null when there is no answer, such as without internet
  static Future<PlaceInfo?> placeAt(
    double latitude,
    double longitude,
    Locale locale,
  ) async {
    try {
      final places = await Geocoding()
          .placemarkFromCoordinates(latitude, longitude, locale: locale)
          .timeout(const Duration(seconds: 10));
      return places.isEmpty ? null : PlaceInfo.fromPlacemark(places.first);
    } catch (error) {
      debugPrint('LocationHelper: $error');
      return null;
    }
  }

  static Future<Position> _position() async {
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(timeLimit: _timeLimit),
      );
    } on LocationServiceDisabledException {
      // Google's "location accuracy" was refused, so use the phone's GPS
      return await Geolocator.getCurrentPosition(
        locationSettings: AndroidSettings(
          forceLocationManager: true,
          timeLimit: _timeLimit,
        ),
      );
    }
  }
}
