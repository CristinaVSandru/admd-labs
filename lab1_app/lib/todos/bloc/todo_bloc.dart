import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/todo.dart';
import '../todos_repository.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc(this._repo) : super(const TodoState()) {
    on<LoadTodos>(_onLoad);
    on<AddTodo>(_onAdd);
    on<ToggleTodo>(_onToggle);
    on<RemoveTodo>(_onRemove);
  }

  final TodoRepository _repo;

  Future<void> _onLoad(LoadTodos event, Emitter<TodoState> emit) async {
    emit(state.copyWith(loading: true));
    final todos = await _repo.fetchTodos();
    emit(TodoState(todos: todos, loading: false));
  }

  void _onAdd(AddTodo event, Emitter<TodoState> emit) {
    final nextId = state.todos.isEmpty
        ? 1
        : state.todos.map((t) => t.id).reduce((a, b) => a > b ? a : b) + 1;
    final newTodo = Todo(id: nextId, title: event.title);
    emit(state.copyWith(todos: [...state.todos, newTodo]));
  }

  void _onToggle(ToggleTodo event, Emitter<TodoState> emit) {
    emit(state.copyWith(
      todos: [
        for (final t in state.todos)
          if (t.id == event.id) t.copyWith(completed: !t.completed) else t,
      ],
    ));
  }

  void _onRemove(RemoveTodo event, Emitter<TodoState> emit) {
    emit(state.copyWith(
      todos: state.todos.where((t) => t.id != event.id).toList(),
    ));
  }
}