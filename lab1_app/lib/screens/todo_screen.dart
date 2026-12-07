import 'package:flutter/material.dart';
import '../api/todo_api.dart'; 
import '../models/todo.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Todos from API'),
      ),
      body: FutureBuilder<List<Todo>>(
        future: fetchTodos(), 
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } 
          else if (snapshot.hasError) {
            return const Center(child: Text('Error: Couldn t get the data.'));
          } 
          else {
            final listaTodos = snapshot.data!;
            
            return ListView.builder(
              itemCount: listaTodos.length,
              itemBuilder: (context, index) {
                final todo = listaTodos[index];
                return ListTile(
                  title: Text(todo.title),
                  leading: Icon(
                    todo.completed ? Icons.check_box : Icons.check_box_outline_blank,
                    color: todo.completed ? Colors.green : Colors.grey,
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}