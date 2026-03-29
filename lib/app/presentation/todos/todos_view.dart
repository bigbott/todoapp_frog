import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'todos_controller.dart';

class TodosView extends GetView<TodosController> {
  const TodosView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TodosView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'TodosView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
