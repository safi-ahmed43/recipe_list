import 'dart:convert';
import 'package:flutter/material.dart';
import '../data/recipe_data.dart';
import '../models/recipe.dart';
import '../widgets/card_design.dart';

class RecipeScreen extends StatelessWidget {
  const RecipeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> data = jsonDecode(recipesJsonData);
    final List<dynamic> recipeList = data['recipes'];
    final List<Recipe> recipes =
    recipeList.map((item) => Recipe.fromJson(item)).toList();

    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent[50],
      appBar: AppBar(
          title: const Text('Recipes'),
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return RecipeTile(recipe: recipes[index]);
        },
      ),
    );
  }
}