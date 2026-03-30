import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todoapp_frog/app/data/models/todo.dart';
import 'todos_controller.dart';

class TodosView extends GetView<TodosController> {
  const TodosView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Todos'.tr),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => _showNewTodoBottomSheet(context),
            child: Text('New Todo'.tr),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilterRadioGroup(),
          _buildActionButtons(),
          Expanded(child: _buildTodoList()),
        ],
      ),
    );
  }

  Widget _buildFilterRadioGroup() {
    return GetBuilder<TodosController>(
      builder: (controller) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildRadioOption(TodoFilter.all, 'All'.tr),
            const SizedBox(width: 16),
            _buildRadioOption(TodoFilter.active, 'Active'.tr),
            const SizedBox(width: 16),
            _buildRadioOption(TodoFilter.done, 'Done'.tr),
          ],
        ),
      ),
    );
  }

  Widget _buildRadioOption(TodoFilter filter, String label) {
    return GetBuilder<TodosController>(
      builder: (controller) => Row(
        children: [
          Radio<TodoFilter>(
            value: filter,
            groupValue: controller.currentFilter,
            onChanged: (value) => controller.setFilter(value!),
          ),
          Text(label),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return GetBuilder<TodosController>(
      builder: (controller) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: controller.selectedTodos.isEmpty ? null : controller.markSelectedAsDone,
              child: Text('Done'.tr),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: controller.selectedTodos.isEmpty ? null : controller.markSelectedAsUndone,
              child: Text('Undone'.tr),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: controller.selectedTodos.isEmpty ? null : controller.deleteSelectedTodos,
              child: Text('Delete'.tr),
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildTodoList() {
    return GetBuilder<TodosController>(
      builder: (controller) {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final todos = controller.filteredTodos;
        if (todos.isEmpty) {
          return Center(child: Text('No todos found'.tr));
        }

        return ListView.builder(
          itemCount: todos.length,
          itemBuilder: (context, index) {
            final todo = todos[index];
            return _buildTodoItem(todo);
          },
        );
      },
    );
  }

  Widget _buildTodoItem(Todo todo) {
    return GetBuilder<TodosController>(
      builder: (controller) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
        child: ListTile(
          leading: Checkbox(
            value: controller.selectedTodos.contains(todo.id),
            onChanged: (checked) => controller.toggleTodoSelection(todo.id),
          ),
          title: Text(
            todo.title,
          ),
        ),
      ),
    );
  }

  void _showNewTodoBottomSheet(BuildContext context) {
    final textController = TextEditingController();
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16.0,
          right: 16.0,
          top: 16.0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: textController,
              decoration: InputDecoration(
                labelText: 'Todo title'.tr,
                border: const OutlineInputBorder(),
              ),
              autofocus: true,
              onSubmitted: (text) {
                if (text.trim().isNotEmpty) {
                  controller.createTodo(text.trim());
                  Navigator.pop(context);
                }
              },
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Cancel'.tr),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    final text = textController.text.trim();
                    if (text.isNotEmpty) {
                      controller.createTodo(text);
                      Navigator.pop(context);
                    }
                  },
                  child: Text('Create'.tr),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}