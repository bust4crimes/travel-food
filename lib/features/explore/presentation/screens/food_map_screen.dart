import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../widgets/nearby_places_sheet.dart';

class FoodMapScreen extends StatefulWidget {
  const FoodMapScreen({super.key});

  @override
  State<FoodMapScreen> createState() => _FoodMapScreenState();
}

class _FoodMapScreenState extends State<FoodMapScreen> {
  static const LatLng _binondo = LatLng(14.6006, 120.9752);

  late final Set<Marker> _markers;

  @override
  void initState() {
    super.initState();
    _markers = {
      Marker(
        markerId: const MarkerId('binondo'),
        position: _binondo,
        infoWindow: const InfoWindow(title: 'Binondo, Manila'),
        onTap: _onMarkerTapped,
      ),
    };
  }

  void _onMarkerTapped() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      builder: (_) => NearbyPlacesSheet(
        lat: _binondo.latitude,
        lng: _binondo.longitude,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: _binondo,
          zoom: 15,
        ),
        markers: _markers,
        onMapCreated: (_) {},
        onTap: (_) {},
      ),
    );
  }
}
