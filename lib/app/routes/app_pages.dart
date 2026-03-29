import 'package:get/get.dart';


import '../presentation/todos/todos_binding.dart';
import '../presentation/todos/todos_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.TODOS;

  static final routes = [
    GetPage(
      name: _Paths.TODOS,
      page: () => const TodosView(),
      binding: TodosBinding(),
    ),
  ];
}
