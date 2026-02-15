import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthPage(),
    );
  }
}

class AuthPage extends StatefulWidget {
  @override
  _AuthPageState createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool showSignIn = true; // controls which layout to show

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Auth Page")),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => setState(() => showSignIn = true),
                child: const Text("Sign In"),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () => setState(() => showSignIn = false),
                child: const Text("Sign Up"),
              ),
            ],
          ),
          Expanded(
            child: Center(
              child: showSignIn
                  ? Column( // Sign In layout
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text("Sign In Form"),
                        TextField(decoration: InputDecoration(hintText: "Email")),
                        TextField(decoration: InputDecoration(hintText: "Password")),
                      ],
                    )
                  : Column( // Sign Up layout
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text("Sign Up Form"),
                        TextField(decoration: InputDecoration(hintText: "Name")),
                        TextField(decoration: InputDecoration(hintText: "Email")),
                        TextField(decoration: InputDecoration(hintText: "Password")),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
