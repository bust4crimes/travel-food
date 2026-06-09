import 'package:flutter/material.dart';
import '../../data/models/place.dart';
import '../../data/services/places_api_service.dart';

class NearbyPlacesSheet extends StatelessWidget {
  final double lat;
  final double lng;

  const NearbyPlacesSheet({
    super.key,
    required this.lat,
    required this.lng,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return SizedBox(
      height: screenHeight * 0.55,
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        child: FutureBuilder<List<Place>>(
          future: PlacesApiService().getNearbySpots(lat, lng),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'Failed to load places:\n${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ),
              );
            }

            final places = snapshot.data ?? [];
            if (places.isEmpty) {
              return const Center(
                child: Text('No places found nearby.'),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: places.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final place = places[index];
                final distanceKm = (place.distance / 1000).toStringAsFixed(1);

                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                    child: Icon(
                      place.category.toLowerCase().contains('restaurant') ||
                              place.category.toLowerCase().contains('food')
                          ? Icons.restaurant
                          : Icons.landscape,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                  title: Text(place.name),
                  subtitle: Text('${place.category} • $distanceKm km'),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
