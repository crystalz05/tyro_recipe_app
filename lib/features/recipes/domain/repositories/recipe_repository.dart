

import 'package:dartz/dartz.dart';
import 'package:tyro_recipe_app/core/error/failures.dart';
import 'package:tyro_recipe_app/features/recipes/domain/entities/recipe_categories.dart';

abstract class RecipeRepository {

  Future<Either<Failure, List<RecipeCategory>>> getCategories();
}