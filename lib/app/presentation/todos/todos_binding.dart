import 'package:get/get.dart';

import 'todos_controller.dart';

class TodosBinding extends Binding {
  @override
  List<Bind> dependencies() {
    return [
      Bind.put<TodosController>(
        TodosController(),
      )
    ];
  }
}
