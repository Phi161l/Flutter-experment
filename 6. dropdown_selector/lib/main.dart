import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EmailTypeSelector(),
    );
  }
}

class EmailTypeSelector extends StatefulWidget {
  const EmailTypeSelector({super.key});

  @override
  State<EmailTypeSelector> createState() => _EmailTypeSelectorState();
}



class _EmailTypeSelectorState extends State<EmailTypeSelector> {
  String? selectedType;

  final emailTypes = [
    "Job Application",
    "Application Follow-up",
    "Meeting Request",
    "Thank You Email",
    "General Inquiry",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Email Type")),
      body: Center(
        child: DropdownButton<String>(
          value: selectedType,
          hint: const Text("Choose Email Type"),
          items: emailTypes.map((type) {
            return DropdownMenuItem<String>(
              value: type,
              child: Text(type),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => selectedType = value);
            debugPrint("User selected email type: $value");
          },
        ),
      ),
    );
  }
}
