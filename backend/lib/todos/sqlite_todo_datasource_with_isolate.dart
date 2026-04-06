import 'dart:isolate';
import 'package:backend/todos/todo.dart';
import 'package:backend/todos/todo_datasource_interface.dart';
import 'package:sqlite3/sqlite3.dart';

class SqliteDatasourceWithIsolate implements TodoDataSourceInterface {
  late final SendPort _sendPort;

  SqliteDatasourceWithIsolate._();

  static Future<SqliteDatasourceWithIsolate> create() async {
    final instance = SqliteDatasourceWithIsolate._();
    await instance._init();
    return instance;
  }

  Future<void> _init() async {
    final receivePort = ReceivePort();

    await Isolate.spawn(_dbIsolateEntry, receivePort.sendPort);

    _sendPort = await receivePort.first as SendPort;
  }

  Future<List<Todo>> _request(Map<String, Object?> message) async {
    final responsePort = ReceivePort();

    _sendPort.send({
      ...message,
      'replyTo': responsePort.sendPort,
    });

    final result = await responsePort.first as List;

    return result
        .map((e) =>
            Todo.fromMap(Map<String, Object?>.
            from(e as Map<String, Object?>),),)
        .toList();
  }

  @override
  Future<List<Todo>> createTodo(Todo todo) {
    return _request({
      'type': 'create',
      'todo': todo.toMap(),
    });
  }

  @override
  Future<List<Todo>> getTodos() {
    return _request({
      'type': 'getAll',
    });
  }

  @override
  Future<List<Todo>> updateTodos(List<Todo> todos) {
    return _request({
      'type': 'update',
      'todos': todos.map((e) => e.toMap()).toList(),
    });
  }

  @override
  Future<List<Todo>> deleteTodos(List<String> ids) {
    return _request({
      'type': 'delete',
      'ids': ids,
    });
  }

  void _dbIsolateEntry(SendPort mainSendPort) {
    final port = ReceivePort();
    mainSendPort.send(port.sendPort);

    final db = sqlite3.open('app.db');

    db.execute('PRAGMA journal_mode = WAL;');

    db.execute('''
    CREATE TABLE IF NOT EXISTS todos (
      id TEXT PRIMARY KEY,
      title TEXT NOT NULL,
      isDone INTEGER NOT NULL
    );
  ''');

    port.listen((message) {
      final type = message['type'] as String;
      final SendPort replyTo = message['replyTo'] as SendPort;

      try {
        switch (type) {
          case 'create':
            final todo = Map<String, Object?>.from(
                message['todo'] as Map<String, Object?>);
            db.execute(
              'INSERT INTO todos (id, title, isDone) VALUES (?, ?, ?)',
              [todo['id'], todo['title'], todo['isDone']],
            );
            break;

          case 'update':
            final todos = List<Map<dynamic, dynamic>>.from(message['todos'] as List<dynamic>);
            final stmt = db.prepare(
              'UPDATE todos SET title = ?, isDone = ? WHERE id = ?',
            );

            for (final t in todos) {
              stmt.execute([t['title'], t['isDone'], t['id']]);
            }

            stmt.dispose();
            break;

          case 'delete':
            final ids = List<String>.from(message['ids'] as List<String>);
            final stmt = db.prepare('DELETE FROM todos WHERE id = ?');

            for (final id in ids) {
              stmt.execute([id]);
            }

            stmt.dispose();
            break;

          case 'getAll':
            // nothing extra
            break;
        }

        final result = db.select('SELECT * FROM todos');

        replyTo.send(
          result.map((row) => row.toTableColumnMap()).toList(),
        );
      } catch (e) {
        replyTo.send([]);
      }
    });
  }
}
