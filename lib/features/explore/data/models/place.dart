class Place {
  final String id;
  final String name;
  final String category;
  final String formattedAddress;
  final int distance;

  const Place({
    required this.id,
    required this.name,
    required this.category,
    required this.formattedAddress,
    required this.distance,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    final categories = json['categories'] as List<dynamic>?;
    final category = (categories != null && categories.isNotEmpty)
        ? (categories.first as Map<String, dynamic>)['name'] as String? ?? ''
        : '';

    return Place(
      id: json['fsq_id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      category: category,
      formattedAddress: json['location'] != null
          ? (json['location'] as Map<String, dynamic>)['formatted_address']
                  as String? ??
              ''
          : '',
      distance: json['distance'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'fsq_id': id,
        'name': name,
        'categories': [{'name': category}],
        'location': {'formatted_address': formattedAddress},
        'distance': distance,
      };
}
