
typedef Method = Future<dynamic> Function(Map<String, dynamic>? params);

class JrpcMethod {
  final String name;
  final Method method;

  const JrpcMethod({required this.name, required this.method});
}
