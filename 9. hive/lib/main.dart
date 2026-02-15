import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import './home_page.dart';
import './models/user.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register adapter for custom User object
  Hive.registerAdapter(UserAdapter());

  // Open the box to store User objects
  await Hive.openBox<User>('settingsBox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hive Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}
