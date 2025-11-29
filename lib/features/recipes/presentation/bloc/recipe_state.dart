
import 'package:equatable/equatable.dart';
import 'package:tyro_recipe_app/features/recipes/domain/entities/recipe_categories.dart';

abstract class RecipeState extends Equatable {
  @override
  List<Object?> get props => [];
}

class RecipeInitial extends RecipeState{}

class RecipeLoading extends RecipeState{}

class RecipeLoaded extends RecipeState{
  final List<RecipeCategory> categories;

  RecipeLoaded({required this.categories});

  @override
  List<Object?> get props => [categories];
}

class RecipeError extends RecipeState{
  final String message;

  RecipeError({required this.message});

  @override
  List<Object?> get props => [message];
}


