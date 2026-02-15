// simple like counter using setstate
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ✅ A StatelessWidget (doesn't change once built)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: statechange(),
    );
  }
}


class statechange extends StatefulWidget {
  const statechange({super.key});

  @override
  State<statechange> createState() => _statechangeState();
}

class _statechangeState extends State<statechange> {
  int likes = 0; // state variable

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    likes++;
                  });
                },
                child: const Text("👍 Like"),
              ),
              const SizedBox(width: 12),
              Text("Likes: $likes"), 
            ],
        ),
      )
    );
  }
}