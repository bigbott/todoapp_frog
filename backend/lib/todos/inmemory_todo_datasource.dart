import 'package:backend/todos/todo.dart';
import 'package:backend/todos/todo_datasource_interface.dart';

class InmemoryTodoDatasource implements TodoDataSourceInterface {
  InmemoryTodoDatasource._();
  static final _instance = InmemoryTodoDatasource._();
  factory InmemoryTodoDatasource() => _instance;

  final List<Todo> _todos = [];

  @override
  Future<List<Todo>> createTodo(Todo todo) async {
    _todos.add(todo);
    return List.from(_todos);
  }

  @override
  Future<List<Todo>> getTodos() async {
    return List.from(_todos);
  }

  @override
  Future<List<Todo>> deleteTodos(List<String> ids) async {
    _todos.removeWhere((todo) => ids.contains(todo.id));
    return List.from(_todos);
  }

  @override
  Future<List<Todo>> updateTodos(List<Todo> todos) async {
    for (final updatedTodo in todos) {
      final index = _todos.indexWhere((todo) => todo.id == updatedTodo.id);
      if (index != -1) {
        _todos[index] = _todos[index].copyWith(isDone: updatedTodo.isDone);
      }
    }
    return List.from(_todos);
  }
}
