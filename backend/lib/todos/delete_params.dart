import 'dart:convert';
import 'package:equatable/equatable.dart';

class DeleteParams extends Equatable {
  final List<String> ids;

  const DeleteParams({
    required this.ids,
  });

  DeleteParams copyWith({
    List<String>? ids,
  }) {
    return DeleteParams(
      ids: ids ?? this.ids,
    );
  }

  factory DeleteParams.fromJson(String str) => DeleteParams.fromMap(json.decode(str) as Map<String, dynamic>);

  String toJson() => json.encode(toMap());

  factory DeleteParams.fromMap(Map<String, dynamic> json) => DeleteParams(
        ids: List<String>.from(json['ids'] as List<dynamic>),
      );

  Map<String, dynamic> toMap() => {
        'ids': List<dynamic>.from(ids.map((x) => x)),
      };

  @override
  List<Object?> get props => [ids];

  @override
  bool get stringify => true;
}