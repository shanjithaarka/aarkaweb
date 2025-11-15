import 'package:aarkaweb/resources/app_theme.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddressWidget extends StatelessWidget {
  const AddressWidget({
    super.key,
    this.isMobile = false,
    this.isTablet = false,
  });

  final bool isMobile;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    final height = getHeight(
      context,
      percent:
          isMobile
              ? 80
              : isTablet
              ? 75
              : 70,
    );
    final iconSize =
        isMobile
            ? 32.0
            : isTablet
            ? 48.0
            : 64.0;
    final bool isDesktop = !isMobile && !isTablet;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      margin: EdgeInsets.symmetric(
        horizontal:
            isMobile
                ? 16
                : isTablet
                ? 24
                : 32,
      ),
      height: height,
      child: Flex(
        direction: isMobile || isTablet ? Axis.vertical : Axis.horizontal,
        children: [
          Expanded(
            flex: 2,
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  // color: Color(0xFFFDEECB),
                  borderRadius: BorderRadius.circular(12),
                ),
                height: height * 0.5,
                width: height * 0.5,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_pin,
                      size: iconSize,
                      color:
                          AppTheme.isDarkMode(context)
                              ? Theme.of(context).colorScheme.onSurface
                              : Theme.of(context).colorScheme.primary,
                    ),
                    SelectableText(
                      "#367/06, Mullamparappu, Erode, Tamil Nadu 638002",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color:
                            AppTheme.isDarkMode(context)
                                ? Theme.of(context).colorScheme.onSurface
                                : Theme.of(context).colorScheme.primary,
                        fontSize:
                            isDesktop
                                ? 14
                                : isTablet
                                ? 10
                                : 8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(flex: 3, child: GoogleMapWidget()),
        ],
      ),
    );
  }
}

class GoogleMapWidget extends StatelessWidget {
  GoogleMapWidget({super.key});
  final CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(11.290964131323797, 77.72578234867964),

    zoom: 14.4746,
  );

  @override
  Widget build(BuildContext context) {
    // final _controller = GoogleMapController
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      padding: EdgeInsets.all(16.0),
      child: Center(
        child: GoogleMap(
          mapType: MapType.hybrid,
          initialCameraPosition: _kGooglePlex,
          markers: {
            Marker(
              markerId: MarkerId('aarka_location'),
              position: LatLng(11.290964131323797, 77.72578234867964),
              infoWindow: InfoWindow(title: 'Aarka Projects'),
            ),
          },
          onMapCreated: (GoogleMapController controller) {
            // _controller.complete(controller);
          },
        ),
      ),
    );
  }
}
