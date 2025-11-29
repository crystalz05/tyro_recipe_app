import 'package:get_it/get_it.dart';
import 'package:tyro_recipe_app/features/recipes/data/datasources/recipe_remote_datasource.dart';
import 'package:tyro_recipe_app/features/recipes/data/repositories/recipe_repository_impl.dart';
import 'package:tyro_recipe_app/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:tyro_recipe_app/features/recipes/domain/usecases/get_recipe_categories.dart';
import 'package:tyro_recipe_app/features/recipes/presentation/bloc/recipe_bloc.dart';
import 'package:tyro_recipe_app/features/recipes/presentation/bloc/recipe_state.dart';

import 'package:http/http.dart' as http;

final sl = GetIt.instance;

Future<void> init() async {


  sl.registerFactory(
      () => RecipeBloc(getRecipeCategories: sl())
  );

  sl.registerLazySingleton(()=> GetRecipeCategories(sl()));

  sl.registerLazySingleton<RecipeRepository>(
      ()=> RecipeRepositoryImpl(remoteDatasource: sl())
  );

  sl.registerLazySingleton<RecipeRemoteDatasource>(
      ()=> RecipeRemoteDataSourceImpl(client: sl())
  );

  sl.registerLazySingleton(()=> http.Client());

}