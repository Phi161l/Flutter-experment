import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/utils/input_converter.dart';
import 'features/todo/data/repositories/todo_repository_impl.dart';
import 'features/todo/domain/usecases/add_todo.dart';
import 'features/todo/presentation/bloc/todo_bloc.dart';
import 'features/todo/presentation/pages/todo_page.dart';


void main() {
  final repository = TodoRepositoryImpl();
  final addTodo = AddTodo(repository);
  final inputConverter = InputConverter();

  runApp(MyApp(
    addTodo: addTodo,
    inputConverter: inputConverter,  
  ));
}




class MyApp extends StatelessWidget {
  final AddTodo addTodo;
  final InputConverter inputConverter;

  const MyApp({
    super.key,
    required this.addTodo,
    required this.inputConverter,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) =>
            TodoBloc(addTodo: addTodo, inputConverter: inputConverter),
        child: TodoPage(),
      ),
    );
  }
}
