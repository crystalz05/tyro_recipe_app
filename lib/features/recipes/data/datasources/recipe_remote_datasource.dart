import 'dart:convert';

import 'package:tyro_recipe_app/features/recipes/data/models/recipe_category_model.dart';
import 'package:http/http.dart' as http;

abstract class RecipeRemoteDatasource {
  Future<List<RecipeCategoryModel>> getCategories();
}

class RecipeRemoteDataSourceImpl implements RecipeRemoteDatasource {

  final http.Client client;

  static const baseUrl = "https://www.themealdb.com/api/json/v1/1";

  RecipeRemoteDataSourceImpl({
    required this.client
  });

  @override
  Future<List<RecipeCategoryModel>> getCategories() async {

    final response = await client.get(
      Uri.parse('$baseUrl/categories.php'),
    );

    if (response.statusCode == 200){
      final jsonData = json.decode(response.body);
      final categories = (jsonData['categories'] as List)
          .map((category) => RecipeCategoryModel.fromJson(category)).toList();
      return categories;
    }else{
      throw Exception("Failed to load categories");
    }
  }
}