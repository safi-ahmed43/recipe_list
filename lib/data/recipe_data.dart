import 'dart:convert';

import 'package:recipe_app/models/recipe.dart';

class RecipeData {
  String recipeData = ''' {

    "recipes": [

      {

        "title": "Pasta Carbonara",

        "description": "Creamy pasta dish with bacon and cheese.",

        "ingredients": ["spaghetti", "bacon", "egg", "cheese"]
      },

      {

        "title": "Caprese Salad",

        "description": "Simple and refreshing salad with tomatoes, mozzarella, and basil.",

        "ingredients": ["tomatoes", "mozzarella", "basil"]
      },

      {

        "title": "Banana Smoothie",

        "description": "Healthy and creamy smoothie with bananas and milk.",

        "ingredients": ["bananas", "milk"]
      },

      {

        "title": "Chicken Stir-Fry",

        "description": "Quick and flavorful stir-fried chicken with vegetables.",

        "ingredients": ["chicken breast", "broccoli", "carrot", "soy sauce"]
      },

      {

        "title": "Grilled Salmon",

        "description": "Delicious grilled salmon with lemon and herbs.",

        "ingredients": ["salmon fillet", "lemon", "olive oil", "dill"]
      },

      {

        "title": "Vegetable Curry",

        "description": "Spicy and aromatic vegetable curry.",

        "ingredients": ["mixed vegetables", "coconut milk", "curry powder"]
      },

      {

        "title": "Berry Parfait",

        "description": "Layered dessert with fresh berries and yogurt.",

        "ingredients": ["berries", "yogurt", "granola"]
      }

    ]
  }''';

  late final Map<String, dynamic> decodeData = jsonDecode(recipeData);

  late final recipe = decodeData['recipes'].map((item) {
    return Recipe(
      title: item['title'],
      description: item['description'],
      ingredients: List<String>.from(item['ingredients']),
    );
  });
}
