import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import './models/user.dart';

class UserForm extends StatefulWidget {
  final Box<User> box;

  const UserForm({super.key, required this.box});

  @override
  State<UserForm> createState() => _UserFormState();
}

class _UserFormState extends State<UserForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();

  void saveData() {
    final String name = _nameController.text;
    final int? age = int.tryParse(_ageController.text);

    if (name.isNotEmpty && age != null) {
      final user = User(name: name, age: age);
      widget.box.put('user', user); // save the whole object

      _nameController.clear();
      _ageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _nameController,
          decoration: const InputDecoration(labelText: "Enter Name"),
        ),
        TextField(
          controller: _ageController,
          decoration: const InputDecoration(labelText: "Enter Age"),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: saveData,
          child: const Text("Save User"),
        ),
      ],
    );
  }
}
