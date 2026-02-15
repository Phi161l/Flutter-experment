import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import './user_form.dart';
import './models/user.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Box<User> box;

  @override
  void initState() {
    super.initState();
    box = Hive.box<User>('settingsBox'); // already opened in main.dart
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hive Demo - Custom Object")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Input form
            UserForm(box: box),

            const SizedBox(height: 20),

            // Display saved user data
            ValueListenableBuilder(
              valueListenable: box.listenable(),
              builder: (context, Box<User> box, _) {
                final user =
                    box.get('user', defaultValue: User(name: 'Guest', age: 0));

                return Text(
                  "Name: ${user?.name}, Age: ${user?.age}",
                  style: const TextStyle(fontSize: 20),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
