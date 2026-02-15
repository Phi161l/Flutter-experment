import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/email/presentation/bloc/email_bloc.dart';
import 'features/email/presentation/pages/email_demo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EmailBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const EmailDemoPage(),
      ),
    );
  }
}
