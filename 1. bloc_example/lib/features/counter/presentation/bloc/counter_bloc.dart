import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/counter_entity.dart';
import '../../domain/usecases/increment_counter.dart';
import '../../domain/usecases/decrement_counter.dart';
import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  final IncrementCounter incrementUseCase;
  final DecrementCounter decrementUseCase;

  CounterBloc({
    required this.incrementUseCase,
    required this.decrementUseCase,
  }) : super(const CounterState(CounterEntity(0))) {
    on<IncrementCounterEvent>((event, emit) {
      final newValue = incrementUseCase();
      emit(CounterState(CounterEntity(newValue)));
    });

    on<DecrementCounterEvent>((event, emit) {
      final newValue = decrementUseCase();
      emit(CounterState(CounterEntity(newValue)));
    });
  } 
}
