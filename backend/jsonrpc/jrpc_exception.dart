
final class JrpcException implements Exception {
  final String message;
  const JrpcException(this.message);

  @override
  String toString() => 'RpcException: $message';
}
