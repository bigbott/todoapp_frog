---
name: dart-models
description: Dart models generation. How to generate full model (data object) class from the given JSON string or class stub
---
Generated model should contain: 

1. Import 
```
import 'dart:convert' hide json;
import 'package:equatable/equatable.dart';
```

2. `extends Equatable`
3. `copyWith` method
4. `fromJson(String json)` factory constructor
5. `String toJson` method
6. `fromMap(Map<String, dynamic> map)` factory constructor
7. `Map<String, dynamic> toMap` method
8. `get props`
9. `get stringify`

Input examples: 
1.
```
class Todo {
  final String id;
  final String title;
  final bool isDone;

}
```
2.
```
{"title": "buy milk", "isDone": false, "id": "1"}

```
Output: 

```
import 'dart:convert';
import 'package:equatable/equatable.dart';

class Todo extends Equatable {
  final String id;
  final String title;
  final bool isDone;

  const Todo({
    required this.id,
    required this.title,
    required this.isDone,
  });

  Todo copyWith({
    String? id,
    String? title,
    bool? isDone,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
    );
  }

  factory Todo.fromJson(String json) =>
      Todo.fromMap(jsonDecode(json) as Map<String, dynamic>);

  String toJson() => jsonEncode(toMap());

  factory Todo.fromMap(Map<String, dynamic> map) => Todo(
        id: map['id'] as String,
        title: map['title'] as String,
        isDone: map['isDone'] as bool,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'isDone': isDone,
      };

  @override
  List<Object?> get props => [id, title, isDone];

  @override
  bool get stringify => true;
}

```

