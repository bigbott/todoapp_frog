import 'dart:convert';
import 'package:equatable/equatable.dart';
import 'package:backend/todos/todo.dart';

class UpdateParams extends Equatable {
  final List<Todo> todos;

  const UpdateParams({
    required this.todos,
  });

  UpdateParams copyWith({
    List<Todo>? todos,
  }) {
    return UpdateParams(
      todos: todos ?? this.todos,
    );
  }

  factory UpdateParams.fromJson(String str) => UpdateParams.fromMap(json.decode(str) as Map<String, dynamic>);

  String toJson() => json.encode(toMap());

  factory UpdateParams.fromMap(Map<String, dynamic> json) => UpdateParams(
        todos: List<Todo>.from((json['todos'] as List<dynamic>).map((x) => Todo.fromMap(x as Map<String, dynamic>))),
      );

  Map<String, dynamic> toMap() => {
        'todos': List<dynamic>.from(todos.map((x) => x.toMap())),
      };

  @override
  List<Object?> get props => [todos];

  @override
  bool get stringify => true;
}