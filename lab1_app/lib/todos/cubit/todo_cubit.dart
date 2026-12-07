import 'package:flutter_bloc/flutter_bloc.dart';
import '../../api/todo_api.dart';
import '../../models/todo.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(const TodoState());

  Future<void> load() async {
    emit(state.copyWith(loading: true));
    final todos = await fetchTodos();
    emit(TodoState(todos: todos, loading: false));
  }

  void add(String title) {
    final nextId = state.todos.isEmpty
        ? 1
        : state.todos.map((t) => t.id).reduce((a, b) => a > b ? a : b) + 1;
    final newTodo = Todo(id: nextId, title: title);
    emit(state.copyWith(todos: [...state.todos, newTodo]));
  }

  void toggle(int id) {
    emit(state.copyWith(
      todos: [
        for (final t in state.todos)
          if (t.id == id) t.copyWith(completed: !t.completed) else t,
      ],
    ));
  }

  void remove(int id) {
    emit(state.copyWith(
      todos: state.todos.where((t) => t.id != id).toList(),
    ));
  }
}