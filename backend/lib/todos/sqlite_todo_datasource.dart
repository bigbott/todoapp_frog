import 'package:backend/todos/todo.dart';
import 'package:backend/todos/todo_datasource_interface.dart';
import 'package:sqlite3/sqlite3.dart';

class SqliteTodoDatasource implements TodoDataSourceInterface {
  SqliteTodoDatasource._() {
    db = sqlite3.open('todo.db');
    db.execute('''
      CREATE TABLE IF NOT EXISTS todos (
        id TEXT PRIMARY KEY,
        title TEXT,
        isDone INTEGER
      )
    ''');
    db.execute('PRAGMA journal_mode = WAL;');
  }
  static final _instance = SqliteTodoDatasource._();
  factory SqliteTodoDatasource() => _instance;

  late final Database db;

  @override
  Future<List<Todo>> createTodo(Todo todo) async {
    db.execute(
      'INSERT INTO todos (id, title, isDone) VALUES (?, ?, ?)',
      [todo.id, todo.title, if (todo.isDone) 1 else 0],
    );
    return getTodos();
  }

  @override
  Future<List<Todo>> getTodos() async {
    final  result = db.select('SELECT * FROM todos');

    return result
        .map((row) => Todo(
              id: row['id'] as String,
              title: row['title'] as String,
              isDone: row['isDone'] == 1,
            ))
        .toList();
  }

  @override
  Future<List<Todo>> deleteTodos(List<String> ids) async {
    if (ids.isEmpty) return getTodos();
    
    final placeholders = List.filled(ids.length, '?').join(',');
    db.execute('DELETE FROM todos WHERE id IN ($placeholders)', ids);
    return getTodos();
  }

  @override
  Future<List<Todo>> updateTodos(List<Todo> todos) async {
    for (final updatedTodo in todos) {
      db.execute(
        'UPDATE todos SET isDone = ? WHERE id = ?',
        [if (updatedTodo.isDone) 1 else 0, updatedTodo.id],
      );
    }
    return getTodos();
  }

  
}
