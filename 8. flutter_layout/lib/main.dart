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

// ✅ A StatefulWidget (can change - likes counter updates)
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
      appBar: AppBar(
        title: const Text("Profile Card"),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Row: Avatar + Name + Job
              Row(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=3",
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Ibrahim Muhaba",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("Mobile Developer"),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Description
              const Text(
                "Passionate about Flutter & backend. "
                "Loves building apps with clean architecture.",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              // Like button
              Row(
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
                  Text("Likes: $likes"), // <-- we'll fix this
                  // Oops — should show likes
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}











