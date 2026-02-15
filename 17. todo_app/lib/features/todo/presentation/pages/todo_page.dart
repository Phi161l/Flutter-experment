import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/todo_bloc.dart';
import '../bloc/todo_event.dart';
import '../bloc/todo_state.dart';

class TodoPage extends StatelessWidget {
  TodoPage({super.key});
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo App")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: controller),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                context.read<TodoBloc>().add(AddTodoEvent(controller.text));
                controller.clear();
              },
              child: const Text("Add Todo"),
            ),
            const SizedBox(height: 20),
            BlocBuilder<TodoBloc, TodoState>(
              builder: (context, state) {
                if (state is TodoLoading) {
                  return const CircularProgressIndicator();
                } else if (state is TodoAdded) {
                  return Text("Added: ${state.todo.title}");
                } else if (state is TodoError) {
                  return Text(state.message,
                      style: const TextStyle(color: Colors.red));
                }
                return const Text("Enter a todo and press add");
              },
            )
          ],
        ),
      ),
    );
  }
}
