import 'dart:convert';
import 'package:flutter_widgets/model/recipi.dart' show Recipe;

import 'package:http/http.dart' as http;

class RecipeApi {
  static Future<List<Recipe>> getRecipe() async {
    const apiKey = 'YOUR_ACTUAL_API_KEY_HERE';

    var uri = Uri.https('yummly2.p.rapidapi.com', '/feeds/list', {
      "limit": "18",
      "start": "0",
    });

    try {
      print('🔄 Fetching recipes from API...');

      final response = await http.get(
        uri,
        headers: {
          "x-rapidapi-key": apiKey,
          "x-rapidapi-host": "yummly2.p.rapidapi.com",
        },
      );

      print('📡 Status Code: ${response.statusCode}');

      if (response.statusCode != 200) {
        print(' API Error: ${response.body}');
        throw Exception('API request failed: ${response.statusCode}');
      }

      final Map<String, dynamic> data = jsonDecode(response.body);
      print(' API Response decoded successfully');

      List<dynamic> feed = data['feed'] ?? [];
      print(' Found ${feed.length} items in feed');

      List<Map<String, dynamic>> recipesData = [];

      for (var item in feed) {
        try {
          if (item is Map<String, dynamic>) {
            final content = item['content'];
            if (content is Map<String, dynamic>) {
              final details = content['details'];
              if (details is Map<String, dynamic>) {
                recipesData.add(details);
              }
            }
          }
        } catch (e) {
          print(' Skipping item due to error: $e');
        }
      }

      print(' Successfully parsed ${recipesData.length} recipes');

      if (recipesData.isEmpty) {
        print(
          ' Raw API response sample: ${data.toString().substring(0, 200)}...',
        );
      }

      return Recipe.recipesFromSnapshot(recipesData);
    } catch (e) {
      print(' Error in getRecipe: $e');

      return _getMockRecipes();
    }
  }

  static List<Recipe> _getMockRecipes() {
    return [
      Recipe(
        name: 'Chicken Curry',
        image: 'https://images.unsplash.com/photo-1600891964092-4316c288032e',
        rating: 4.8,
        totalTime: '30 min',
      ),
      Recipe(
        name: 'Vegetable Pasta',
        image: 'https://images.unsplash.com/photo-1598866594230-a7c12756260f',
        rating: 4.5,
        totalTime: '25 min',
      ),
      Recipe(
        name: 'Beef Steak',
        image: 'https://images.unsplash.com/photo-1546833999-b9f581a1996d',
        rating: 4.9,
        totalTime: '40 min',
      ),
      Recipe(
        name: 'Fruit Salad',
        image: 'https://images.unsplash.com/photo-1519996529931-28324d5a630e',
        rating: 4.3,
        totalTime: '15 min',
      ),
    ];
  }
}
