
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tyro_recipe_app/features/recipes/presentation/bloc/recipe_bloc.dart';
import 'package:tyro_recipe_app/features/recipes/presentation/bloc/recipe_event.dart';
import 'package:tyro_recipe_app/features/recipes/presentation/bloc/recipe_state.dart';
import 'package:tyro_recipe_app/features/recipes/presentation/pages/recipe_detail_page.dart';

class RecipeListPage extends StatelessWidget {
  const RecipeListPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Recipe Categories"),
        centerTitle: true,
      ),

      body: BlocBuilder<RecipeBloc, RecipeState>(
          builder: (context, state){

            if(state is RecipeInitial){
              context.read<RecipeBloc>().add(LoadCategoriesEvent());
              return const Center(child: CircularProgressIndicator());
            }

            if(state is RecipeLoading){
              return const Center(child: CircularProgressIndicator());
            }

            if (state is RecipeError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.message, style: const TextStyle(color: Colors.red)),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<RecipeBloc>().add(LoadCategoriesEvent());
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if(state is RecipeLoaded){

              return ListView.builder(
                padding: const EdgeInsets.all(8),
                  itemCount: state.categories.length,
                  itemBuilder: (context, index){

                  final category = state.categories[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          category.imageUrl,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(category.name, style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(category.description, maxLines: 2, overflow: TextOverflow.fade),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16,),
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(
                            builder: (context) => RecipeDetailPage(category: category) )
                        );
                      },
                    ),
                  );
                }
              );
            }
            return const SizedBox();
          }
      ),

    );

  }

}