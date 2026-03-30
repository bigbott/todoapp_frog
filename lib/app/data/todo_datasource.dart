import 'package:http/http.dart' as http;
import 'package:todoapp_frog/app/data/models/todo.dart';
import 'package:todoapp_frog/app/data/models/jrpc_request.dart';
import 'package:todoapp_frog/app/data/models/jrpc_response.dart';
import 'package:todoapp_frog/app/data/todo_datasource_interface.dart';

class TodoDatasource implements TodoDataSourceInterface {
  TodoDatasource._();
  static final _instance = TodoDatasource._();
  factory TodoDatasource() => _instance;

  static const String _baseUrl = 'http://localhost:8080';

  @override
  Future<List<Todo>> createTodo(Todo todo) async {
    final request = JrpcRequest(
      method: 'createTodo',
      params: {'todo': todo.toMap()},
    );

    final response = await _sendRequest(request);
    return _parseTodosResponse(response);
  }

  @override
  Future<List<Todo>> getTodos() async {
    final request = JrpcRequest(
      method: 'getTodos',
      params: {},
    );

    final response = await _sendRequest(request);
    return _parseTodosResponse(response);
  }

  @override
  Future<List<Todo>> deleteTodos(List<String> ids) async {
    final request = JrpcRequest(
      method: 'deleteTodos',
      params: {'ids': ids},
    );

    final response = await _sendRequest(request);
    return _parseTodosResponse(response);
  }

  @override
  Future<List<Todo>> updateTodos(List<Todo> todos) async {
    final request = JrpcRequest(
      method: 'updateTodos',
      params: {'todos': todos.map((todo) => todo.toMap()).toList()},
    );

    final response = await _sendRequest(request);
    return _parseTodosResponse(response);
  }

  Future<JrpcResponse> _sendRequest(JrpcRequest request) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json'},
     // body: jsonEncode(request.toMap()),
      body: request.toJson(),
    );

    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    print (response.body);

    return JrpcResponse.fromJson(response.body);
  }

  List<Todo> _parseTodosResponse(JrpcResponse response) {
    if (response.error != null) {
      throw Exception('JSON-RPC Error ${response.error!.code}: ${response.error!.message}');
    }

    final List<dynamic> todosData = response.result as List<dynamic>;
    return todosData.map((data) => Todo.fromMap(data as Map<String, dynamic>)).toList();
  }
}