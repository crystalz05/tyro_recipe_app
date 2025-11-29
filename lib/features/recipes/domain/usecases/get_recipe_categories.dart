
import 'package:dartz/dartz.dart';
import 'package:tyro_recipe_app/core/error/failures.dart';
import 'package:tyro_recipe_app/core/usecases/usecase.dart';
import 'package:tyro_recipe_app/features/recipes/domain/entities/recipe_categories.dart';
import 'package:tyro_recipe_app/features/recipes/domain/repositories/recipe_repository.dart';

class GetRecipeCategories implements UseCase<List<RecipeCategory>, NoParams> {

  final RecipeRepository repository;

  GetRecipeCategories(this.repository);

  @override
  Future<Either<Failure, List<RecipeCategory>>> call(NoParams params) async {
    return await repository.getCategories();
  }
}