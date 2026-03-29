import 'dart:convert';

import 'package:dart_frog/dart_frog.dart';

import 'jrpc_dispatcher.dart';
import 'jrpc_exception.dart';
import 'jrpc_request.dart';
import 'jrpc_response.dart';

final class JrpcHandler {
  JrpcHandler._();
  static final _instance = JrpcHandler._();
  factory JrpcHandler() => _instance;

  Future<Response> handle(Request request, JrpcDispatcher dispatcher) async {
    if (request.method != HttpMethod.post) {
      return Response(statusCode: 405, body: 'Method Not Allowed');
    }
    final body = await request.body();
    if (body.isEmpty) {
      return Response(statusCode: 405, body: 'Request body is empty');
    } 
    final jrpcRequest = JrpcRequest.fromJson(body);

    try {
     
      final result = await dispatcher.dispatch(jrpcRequest);
      final jrpcResponse = JrpcResponse(result: result, id: jrpcRequest.id);

      return Response(
        body: jsonEncode(jrpcResponse),
        headers: {'Content-Type': 'application/json'},
      );
    } on JrpcException catch (e) {
      final jrpcResponse = JrpcResponse(
          error: JrpcError(code: 400, message: e.message), id: jrpcRequest.id);
      return Response(
        statusCode: 400,
        body: jsonEncode(jrpcResponse),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      final jrpcResponse = JrpcResponse(
          error: JrpcError(code: 500, message: e.toString()), id: jrpcRequest.id);
      return Response(    
        statusCode: 500,
        body: jsonEncode(jrpcResponse),
        headers: {'Content-Type': 'application/json'},
      );
    }
  }
}
