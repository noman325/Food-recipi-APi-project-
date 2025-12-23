class Recipe {
  final String name;
  final String image;
  final double rating;
  final String totalTime;

  Recipe({
    required this.name,
    required this.image,
    required this.rating,
    required this.totalTime,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      name: json['name']?.toString() ?? 'No Name',

      image: _getImageUrl(json),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      totalTime: json['totalTime']?.toString() ?? 'N/A',
    );
  }

  static String _getImageUrl(Map<String, dynamic> json) {
    if (json['images'] != null && json['images'] is List) {
      if (json['images'].isNotEmpty) {
        if (json['images'][0]['hostedLargeUrl'] != null) {
          return json['images'][0]['hostedLargeUrl'].toString();
        }
      }
    }

    if (json['image'] != null) {
      return json['image'].toString();
    }

    return 'https://via.placeholder.com/300x200?text=No+Image';
  }

  static List<Recipe> recipesFromSnapshot(List snapshot) {
    return snapshot.map((data) {
      return Recipe.fromJson(data as Map<String, dynamic>);
    }).toList();
  }
}
