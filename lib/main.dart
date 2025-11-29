import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tyro_recipe_app/features/recipes/presentation/bloc/recipe_bloc.dart';

import 'features/recipes/presentation/pages/recipe_list_page.dart';
import 'injection_container.dart' as di;

void main() async {


  WidgetsFlutterBinding.ensureInitialized();

  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider(
          create: (context) => di.sl<RecipeBloc>(),
        child: const RecipeListPage(),
      ),
    );
  }
}
