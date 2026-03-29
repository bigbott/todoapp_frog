// rpc/rpc_router.dart
import 'jrpc_exception.dart';
import 'jrpc_method.dart';
import 'jrpc_request.dart';

class JrpcDispatcher {
  JrpcDispatcher._();
  static final _instance = JrpcDispatcher._();
  factory JrpcDispatcher() => _instance;

  final _methods = <String, Method>{};

  void register(JrpcMethod jrpcMethod) {
    _methods[jrpcMethod.name] = jrpcMethod.method;
  }

  Future<dynamic> dispatch(JrpcRequest request) async {
    final method = _methods[request.method];
    if (method == null) {
      throw JrpcException('Method not found: ${request.method}');
    }
    return method(request.params);
  }
}
