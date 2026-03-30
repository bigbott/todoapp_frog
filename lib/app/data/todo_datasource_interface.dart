
import 'package:todoapp_frog/app/data/models/todo.dart';

abstract interface class TodoDataSourceInterface {
  Future<List<Todo>> createTodo(Todo todo);
  Future<List<Todo>> getTodos();
  Future<List<Todo>> updateTodos(List<Todo> todos);
  Future<List<Todo>> deleteTodos(List<String> ids);
}
