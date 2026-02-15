import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'like_bloc.dart';

void main() {
  runApp(const MyApp());
}

// ✅ Still Stateless
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => LikeBloc(),
        child: const StateChange(),
      ),
    );
  }
}


// ✅ Screen using BLoC
class StateChange extends StatelessWidget {
  const StateChange({super.key});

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
                context.read<LikeBloc>().add(LikePressed());
              },
              child: const Text("👍 Like"),
            ),
            const SizedBox(width: 12),
            BlocBuilder<LikeBloc, LikeState>(
              builder: (context, state) {
                return Text("Likes: ${state.likes}");
              },
            ),
          ],
        ),
      ),
    );
  }
}
