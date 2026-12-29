import 'package:latlong2/latlong.dart';

// The map comes from OpenStreetMap: free and without a key, for light use only.
// An app with many users needs a paid provider, and only this file changes.
// Rules: https://operations.osmfoundation.org/policies/tiles/
class MapConfig {
  static const String tileUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  // The rules ask for a name that is special to each app: change it per project
  static const String userAgent = 'ShopAddressPicker/1.0';

  static const String attribution = '© OpenStreetMap contributors';
  static const String copyrightUrl = 'https://www.openstreetmap.org/copyright';

  // Cairo, when the address has no place yet
  static const LatLng defaultCenter = LatLng(30.0444, 31.2357);
}
