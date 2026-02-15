import '../../domain/repositories/counter_repository.dart';

class CounterRepositoryImpl implements CounterRepository {
  int _value = 0;

  @override
  int getCounter() => _value;

  @override
  int increment() => ++_value;

  @override
  int decrement() => --_value;
}
