import 'dart:convert';

import 'package:backend/todos/todo.dart';
import 'package:equatable/equatable.dart';

class Result extends Equatable {
  final List<Todo> todos;

  const Result({
    required this.todos,
  });

  Result copyWith({
    List<Todo>? todos,
  }) {
    return Result(
      todos: todos ?? this.todos,
    );
  }

  factory Result.fromJson(String str) => Result.fromMap(json.decode(str) as Map<String, dynamic>);

  String toJson() => json.encode(toMap());

  factory Result.fromMap(Map<String, dynamic> json) => Result(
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