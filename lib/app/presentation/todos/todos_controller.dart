import 'package:get/get.dart';
import 'package:todoapp_frog/app/data/todo_datasource.dart';
import 'package:todoapp_frog/app/data/models/todo.dart';

enum TodoFilter { all, active, done }

class TodosController extends GetxController {
  final TodoDatasource _datasource = TodoDatasource();
  
  List<Todo> todos = [];
  Set<String> selectedTodos = {};
  TodoFilter currentFilter = TodoFilter.active;
  bool isLoading = false;

  List<Todo> get filteredTodos {
    switch (currentFilter) {
      case TodoFilter.active:
        return todos.where((todo) => !todo.isDone).toList();
      case TodoFilter.done:
        return todos.where((todo) => todo.isDone).toList();
      case TodoFilter.all:
        return todos.toList();
    }
  }

  List<Todo> get selectedTodoItems {
    return todos.where((todo) => selectedTodos.contains(todo.id)).toList();
  }

  @override
  void onInit() {
    super.onInit();
    loadTodos();
  }

  Future<void> loadTodos() async {
    try {
      isLoading = true;
      update();
      final loadedTodos = await _datasource.getTodos();
      todos = loadedTodos;
      update();
    } catch (e) {
     // Get.snackbar('Error'.tr, 'Failed to load todos: ${e.toString()}'.tr);
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> createTodo(String title) async {
    if (title.trim().isEmpty) return;

    try {
      isLoading = true;
      update();
      final newTodo = Todo(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title.trim(),
        isDone: false,
      );
      
      final updatedTodos = await _datasource.createTodo(newTodo);
      todos = updatedTodos;
      update();
    } catch (e, stacktrace) {
      print(stacktrace);
     // Get.snackbar('Error'.tr, 'Failed to create todo: ${e.toString()}'.tr);
    } finally {
      isLoading = false;
      update();
    }
  }

  // Future<void> updateTodoStatus(Todo todo, bool isDone) async {
  //   try {
  //     final updatedTodo = todo.copyWith(isDone: isDone);
  //     final updatedTodos = await _datasource.updateTodos([updatedTodo]);
  //     todos = updatedTodos;
  //     update();
  //   } catch (e, stacktrace) {
  //     print(stacktrace);
  //   }
  // }

  Future<void> markSelectedAsDone() async {
    if (selectedTodos.isEmpty) return;

    try {
      isLoading = true;
      update();
      final todosToUpdate = selectedTodoItems.map((todo) => todo.copyWith(isDone: true)).toList();
      final updatedTodos = await _datasource.updateTodos(todosToUpdate);
      todos = updatedTodos;
      selectedTodos.clear();
      update();
  } catch (e, stacktrace) {
      print(stacktrace);
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> markSelectedAsUndone() async {
    if (selectedTodos.isEmpty) return;

    try {
      isLoading = true;
      update();
      final todosToUpdate = selectedTodoItems.map((todo) => todo.copyWith(isDone: false)).toList();
      final updatedTodos = await _datasource.updateTodos(todosToUpdate);
      todos = updatedTodos;
      selectedTodos.clear();
      update();
    } catch (e, stacktrace) {
      print(stacktrace);
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> deleteSelectedTodos() async {
    if (selectedTodos.isEmpty) return;

    try {
      isLoading = true;
      update();
      final updatedTodos = await _datasource.deleteTodos(selectedTodos.toList());
      todos = updatedTodos;
      selectedTodos.clear();
      update();
    } catch (e, stacktrace) {
      print(stacktrace);
    } finally {
      isLoading = false;
      update();
    }
  }

  void toggleTodoSelection(String id) {
    if (selectedTodos.contains(id)) {
      selectedTodos.remove(id);
    } else {
      selectedTodos.add(id);
    }
    update();
  }

  void setFilter(TodoFilter filter) {
    currentFilter = filter;
    update();
  }

  void clearSelection() {
    selectedTodos.clear();
    update();
  }
}