import 'dart:convert';

import 'package:equatable/equatable.dart';

class JrpcResponse extends Equatable {
  const JrpcResponse({
     this.jsonrpc = '2.0',
    this.result,
    this.error,
    this.id,
  });

  final String jsonrpc;
  final dynamic result;
  final JrpcError? error;
  final dynamic id;

  factory JrpcResponse.fromJson(String str) =>
      JrpcResponse.fromMap(json.decode(str) as Map<String, dynamic>);

  String toJson() => json.encode(toMap());

  factory JrpcResponse.fromMap(Map<String, dynamic> json) => JrpcResponse(
        jsonrpc: json['jsonrpc'] as String,
        result: json['result'],
        error: json['error'] != null
            ? JrpcError.fromMap(json['error'] as Map<String, dynamic>)
            : null,
        id: json['id'],
      );

  Map<String, dynamic> toMap() => {
        'jsonrpc': jsonrpc,
        'result': result,
        'error': error?.toMap(),
        'id': id,
      };

  JrpcResponse copyWith({
    String? jsonrpc,
    dynamic result,
    JrpcError? error,
    dynamic id,
  }) =>
      JrpcResponse(
        jsonrpc: jsonrpc ?? this.jsonrpc,
        result: result ?? this.result,
        error: error ?? this.error,
        id: id ?? this.id,
      );

  factory JrpcResponse.success(dynamic result, {dynamic id}) => JrpcResponse(
        jsonrpc: '2.0',
        result: result,
        id: id,
      );

  factory JrpcResponse.error(JrpcError error, {dynamic id}) => JrpcResponse(
        jsonrpc: '2.0',
        error: error,
        id: id,
      );

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [jsonrpc, result, error, id];
}

class JrpcError extends Equatable {
  const JrpcError({
    required this.code,
    required this.message,
    this.data,
  });

  final int code;
  final String message;
  final dynamic data;

  factory JrpcError.fromJson(String str) =>
      JrpcError.fromMap(json.decode(str) as Map<String, dynamic>);

  String toJson() => json.encode(toMap());

  factory JrpcError.fromMap(Map<String, dynamic> json) => JrpcError(
        code: json['code'] as int,
        message: json['message'] as String,
        data: json['data'],
      );

  Map<String, dynamic> toMap() => {
        'code': code,
        'message': message,
        'data': data,
      };

  JrpcError copyWith({
    int? code,
    String? message,
    dynamic data,
  }) =>
      JrpcError(
        code: code ?? this.code,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [code, message, data];
}
