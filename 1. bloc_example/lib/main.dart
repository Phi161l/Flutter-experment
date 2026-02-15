import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/counter/presentation/pages/counter_page.dart';
import 'features/counter/domain/usecases/increment_counter.dart';
import 'features/counter/domain/usecases/decrement_counter.dart';
import 'features/counter/data/repositories/counter_repository_impl.dart';
import 'features/counter/presentation/bloc/counter_bloc.dart';

void main() {
  final repository = CounterRepositoryImpl();

  runApp(
    BlocProvider(
      create: (_) => CounterBloc(
        incrementUseCase: IncrementCounter(repository),
        decrementUseCase: DecrementCounter(repository),
      ),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterPage(),
    );
  }
}
