import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final List<Todo> _todos = [];

  @override
  Future<void> addTodo(Todo todo) async {
    _todos.add(todo);
    print("Current Todos: ${_todos.map((t) => t.title).toList()}");
  }
}
 