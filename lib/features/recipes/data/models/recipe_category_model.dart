

import 'package:tyro_recipe_app/features/recipes/domain/entities/recipe_categories.dart';

class RecipeCategoryModel extends RecipeCategory {

  const RecipeCategoryModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.description
  });

  factory RecipeCategoryModel.fromJson(Map<String, dynamic> json){

    return RecipeCategoryModel(
        id: json['idCategory'] as String,
        name: json['strCategory'] as String,
        imageUrl: json['strCategoryThumb'] as String,
        description: json['strCategoryDescription'] as String,
    );
  }

  Map<String, dynamic> toJson(){
    return{
      'idCategory': id,
      'strCategory': name,
      'strCategoryThumb': imageUrl,
      'strCategoryDescription': description,
    };
  }

}