
import 'package:tyro_recipe_app/core/usecases/usecase.dart';
import 'package:tyro_recipe_app/features/recipes/domain/usecases/get_recipe_categories.dart';
import 'package:tyro_recipe_app/features/recipes/presentation/bloc/recipe_event.dart';
import 'package:tyro_recipe_app/features/recipes/presentation/bloc/recipe_state.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class RecipeBloc extends Bloc<RecipeEvent, RecipeState> {

  final GetRecipeCategories getRecipeCategories;

  RecipeBloc({required this.getRecipeCategories}): super(RecipeInitial()){

    on<LoadCategoriesEvent>(_onLoadCategories);
  }

  Future<void> _onLoadCategories(
      LoadCategoriesEvent event,
      Emitter<RecipeState> emit,
      ) async {

    emit(RecipeLoading());

    final failureOrCategories = await getRecipeCategories(NoParams());

    failureOrCategories.fold(
        (failure) => emit(RecipeError(message: 'Failed to fetch categories')),

        (categories) => emit(RecipeLoaded(categories: categories)));
  }
}