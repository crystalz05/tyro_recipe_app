
import 'package:dartz/dartz.dart';
import 'package:tyro_recipe_app/core/error/failures.dart';
import 'package:tyro_recipe_app/features/recipes/data/datasources/recipe_remote_datasource.dart';
import 'package:tyro_recipe_app/features/recipes/domain/entities/recipe_categories.dart';
import 'package:tyro_recipe_app/features/recipes/domain/repositories/recipe_repository.dart';

class RecipeRepositoryImpl implements RecipeRepository {

  final RecipeRemoteDatasource remoteDatasource;


  RecipeRepositoryImpl({required this.remoteDatasource});

  @override
  Future<Either<Failure, List<RecipeCategory>>> getCategories() async{

    try{
      final categories = await remoteDatasource.getCategories();
      return Right(categories);

    }catch(e){
      return Left(ServerFailure());
    }
  }

}