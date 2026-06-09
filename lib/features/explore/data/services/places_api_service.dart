import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place.dart';

class PlacesApiService {
  static const String _baseUrl = 'https://api.foursquare.com/v3/places/search';

  final http.Client _client;

  PlacesApiService({http.Client? client}) : _client = client ?? http.Client();

  static const String _devApiKey = 'fsq3K8xexjZX34cYP7ZuoJg1GT7ypbd3pu6RQKL14F2yCSQ=';

  Future<List<Place>> getNearbySpots(double lat, double lng) async {
    final apiKey = String.fromEnvironment('FOURSQUARE_API_KEY');
    if (apiKey.isEmpty && _devApiKey.isEmpty) {
      throw Exception('FOURSQUARE_API_KEY not set. Use --dart-define=FOURSQUARE_API_KEY=your_key');
    }
    final effectiveKey = apiKey.isNotEmpty ? apiKey : _devApiKey;

    final uri = Uri.parse(_baseUrl).replace(queryParameters: {
      'll': '$lat,$lng',
      'radius': '3000',
      'categories': '13000,16000',
      'limit': '20',
    });

    try {
      final response = await _client.get(
        uri,
        headers: {
          'Authorization': 'Bearer $effectiveKey',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode != 200) {
        throw Exception(
          'Foursquare API error: ${response.statusCode} ${response.body}',
        );
      }

      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final results = body['results'] as List<dynamic>? ?? [];

      return results
          .map((e) => Place.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Network error: $e');
    }
  }

  void dispose() {
    _client.close();
  }
}
