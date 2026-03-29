import 'package:dart_frog/dart_frog.dart';

import '../jsonrpc/jrpc_dispatcher.dart';
import '../jsonrpc/jrpc_handler.dart';

Future<Response> onRequest(RequestContext context) async{
     final dispatcher = JrpcDispatcher();
     final handler = JrpcHandler();

    return  handler.handle(context.request, dispatcher);  
}
