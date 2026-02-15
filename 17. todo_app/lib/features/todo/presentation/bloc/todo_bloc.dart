import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/input_converter.dart';
import '../../domain/entities/todo.dart';
import '../../domain/usecases/add_todo.dart';
import 'todo_event.dart';
import 'todo_state.dart';

const String INVALID_INPUT_MESSAGE = 'Invalid input - cannot be empty.';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final AddTodo addTodo;
  final InputConverter inputConverter;

  TodoBloc({required this.addTodo, required this.inputConverter})
      : super(TodoInitial()) {
    on<AddTodoEvent>((event, emit) async {
      final inputEither = inputConverter.validateNotEmpty(event.title);

      await inputEither.fold(
        (failure) async {
          emit(const TodoError(INVALID_INPUT_MESSAGE));
        }, 
        (title) async {
          emit(TodoLoading());
          final todo = Todo(title: title);      // Creating Data Objects (Allowed Anywhere) same as =>    final list = [1, 2, 3];  or final date = DateTime.now(); 
          await addTodo.call(todo);
          emit(TodoAdded(todo));
        },
      );
    });
  }
}
