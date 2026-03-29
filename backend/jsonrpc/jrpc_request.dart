import 'dart:convert';

import 'package:equatable/equatable.dart';

class JrpcRequest extends Equatable {
  const JrpcRequest({
    this.jsonrpc = '2.0',
    required this.method,
    this.params,
    this.id,
  });

  final String? jsonrpc;
  final String method;
  final Map<String, dynamic>? params;
  final dynamic id;

  factory JrpcRequest.fromJson(String str) =>
      JrpcRequest.fromMap(json.decode(str) as Map<String, dynamic>);

  String toJson() => json.encode(toMap());

  factory JrpcRequest.fromMap(Map<String, dynamic> json) => JrpcRequest(
        jsonrpc: json['jsonrpc'] as String?,
        method: json['method'] as String,
        params: json['params'] as Map<String, dynamic>?,
        id: json['id'],
      );

  Map<String, dynamic> toMap() => {
        'jsonrpc': jsonrpc,
        'method': method,
        'params': params,
        'id': id,
      };

  JrpcRequest copyWith({
    String? jsonrpc,
    String? method,
    Map<String, dynamic>? params,
    dynamic id,
  }) =>
      JrpcRequest(
        jsonrpc: jsonrpc ?? this.jsonrpc,
        method: method ?? this.method,
        params: params ?? this.params,
        id: id ?? this.id,
      );

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [jsonrpc, method, params, id];
}
