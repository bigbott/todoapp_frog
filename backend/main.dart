import 'dart:io';

import 'package:backend/todos/inmemory_todo_datasource.dart';
import 'package:backend/todos/sqlite_todo_datasource.dart';
import 'package:backend/todos/sqlite_todo_datasource_with_isolate.dart';
import 'package:backend/todos/todo.dart';
import 'package:dart_frog/dart_frog.dart';

import 'jsonrpc/jrpc_dispatcher.dart';
import 'jsonrpc/jrpc_method.dart';

Future<void> init(InternetAddress ip, int port) async {
  final dispatcher = JrpcDispatcher();
  //final datasource = InmemoryTodoDatasource();
  //final datasource = SqliteTodoDatasource();
  final datasource = await SqliteDatasourceWithIsolate.create();

  dispatcher.register(
    JrpcMethod(
      name: 'createTodo',
      method: (params) async {
        final todo = Todo.fromMap(params!['todo'] as Map<String, dynamic>);
        final todos = await datasource.createTodo(todo);
        return todos.map((t) => t.toMap()).toList();
      },
    ),
  );

  dispatcher.register(
    JrpcMethod(
      name: 'getTodos',
      method: (params) async {
        final todos = await datasource.getTodos();
        return todos.map((t) => t.toMap()).toList();
      },
    ),
  );

  dispatcher.register(
    JrpcMethod(
      name: 'deleteTodos',
      method: (params) async {
        final ids = List<String>.from(params!['ids'] as List<dynamic>);
        final todos = await datasource.deleteTodos(ids);
        return todos.map((t) => t.toMap()).toList();
      },
    ),
  );

  dispatcher.register(
    JrpcMethod(
      name: 'updateTodos',
      method: (params) async {
        final todosParam = List<Todo>.from((params!['todos'] as List<dynamic>)
            .map((x) => Todo.fromMap(x as Map<String, dynamic>)),);
        final todos = await datasource.updateTodos(todosParam);
        return todos.map((t) => t.toMap()).toList();
      },
    ),
  );
}

Future<HttpServer> run(Handler handler, InternetAddress ip, int port) {
  return serve(handler, ip, port);
}
