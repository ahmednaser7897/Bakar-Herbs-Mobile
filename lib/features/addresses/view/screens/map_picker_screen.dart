import 'dart:async';

import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/helpers/location_helper.dart';
import 'package:bakar_herbs/core/helpers/luanch_url.dart';
import 'package:bakar_herbs/core/map_config.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/custom_button.dart';
import 'package:bakar_herbs/features/componnents/loading_widget.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';

// The pin stays in the middle and the map moves under it.
// Closes with the chosen LatLng, or null when nothing was chosen
class MapPickerScreen extends StatefulWidget {
  final LatLng? initial;
  const MapPickerScreen({super.key, this.initial});

  @override
  State<MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends State<MapPickerScreen> {
  final _map = MapController();
  late LatLng _center = widget.initial ?? MapConfig.defaultCenter;
  Timer? _nameTimer;
  String? _name;
  bool _isNaming = false;
  bool _isLocating = false;

  @override
  void dispose() {
    _nameTimer?.cancel();
    _map.dispose();
    super.dispose();
  }

  // Waits until the map stops, so the name isn't asked for on every move
  void _onMoved(LatLng center) {
    _center = center;
    _nameTimer?.cancel();
    _nameTimer = Timer(const Duration(milliseconds: 600), _readName);
    if (!_isNaming) setState(() => _isNaming = true);
  }

  Future<void> _readName() async {
    final center = _center;
    final place = await LocationHelper.placeAt(
      center.latitude,
      center.longitude,
      context.locale,
    );
    if (!mounted || center != _center) return;
    setState(() {
      _name = place?.name;
      _isNaming = false;
    });
  }

  Future<void> _goToMyPlace() async {
    setState(() => _isLocating = true);
    final result = await LocationHelper.current();
    if (!mounted) return;
    setState(() => _isLocating = false);
    result.fold(
      (reason) => CustomToast.show(message: reason, type: ToastType.error),
      (position) =>
          _map.move(LatLng(position.latitude, position.longitude), 17),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Choose from the map'.tr()),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                FlutterMap(
                  mapController: _map,
                  options: MapOptions(
                    initialCenter: _center,
                    initialZoom: widget.initial == null ? 11 : 17,
                    minZoom: 3,
                    maxZoom: 19,
                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
                    ),
                    onMapReady: () => _onMoved(_center),
                    onPositionChanged: (camera, _) => _onMoved(camera.center),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: MapConfig.tileUrl,
                      tileProvider: NetworkTileProvider(
                        headers: {'User-Agent': MapConfig.userAgent},
                      ),
                      // A part that failed is asked for again when it's back
                      // in view
                      evictErrorTileStrategy:
                          EvictErrorTileStrategy.notVisibleRespectMargin,
                    ),
                  ],
                ),
                // Raised by its own height, so its tip is on the middle
                const IgnorePointer(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 44),
                    child: Icon(
                      Icons.location_on_rounded,
                      size: 48,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
                PositionedDirectional(
                  bottom: 15,
                  start: 15,
                  child: FloatingActionButton.small(
                    heroTag: null,
                    tooltip: 'Use my current location'.tr(),
                    backgroundColor: AppColors.white,
                    onPressed: _isLocating ? null : _goToMyPlace,
                    child: _isLocating
                        ? const LoaderWidget(size: 20)
                        : const Icon(
                            Icons.my_location_rounded,
                            color: AppColors.primary,
                          ),
                  ),
                ),
                // The map licence asks for this, always visible on the map
                PositionedDirectional(
                  bottom: 0,
                  end: 0,
                  child: GestureDetector(
                    onTap: () => LaunchHelper.openUrl(MapConfig.copyrightUrl),
                    child: Container(
                      color: AppColors.white.withValues(alpha: 0.85),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      child: Text(
                        MapConfig.attribution,
                        textDirection: TextDirection.ltr,
                        style: AppTextStyle.subBody.copyWith(fontSize: 11),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: AppColors.backGround2,
            padding: const EdgeInsets.all(15),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  Text(
                    _isNaming
                        ? 'Reading the place name...'.tr()
                        : _name ??
                              "The place is set, but its name isn't available now"
                                  .tr(),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.subTitle,
                  ),
                  const SizedBox(height: 12),
                  CustomButton(
                    text: 'Choose this place'.tr(),
                    onTap: () => Navigator.pop(context, _center),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
