import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'screens/todo_screen.dart';
import 'todos/bloc/todo_bloc.dart';
import 'todos/bloc/todo_event.dart';
import 'todos/todos_repository.dart';

void main() => runApp(
     /* BlocProvider(
        create: (_) => TodoCubit()..load(),
        child: const MaterialApp(
          home: TodoScreen(),
        ),
      ),
      */
      BlocProvider(
        create: (_) => TodoBloc(TodoRepository(Dio()))..add(LoadTodos()),
        child: const MaterialApp(
          home: TodoScreen(),
        ),
      ),
    );

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 1 App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TodoScreen(), 
    );
  }
}