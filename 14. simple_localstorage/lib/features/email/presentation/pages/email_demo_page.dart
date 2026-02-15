import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/email_bloc.dart';
import 'saved_emails_page.dart';

class EmailDemoPage extends StatefulWidget {
  const EmailDemoPage({super.key});

  @override
  State<EmailDemoPage> createState() => _EmailDemoPageState();
}

class _EmailDemoPageState extends State<EmailDemoPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EmailBloc>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Email Demo"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SavedEmailsPage(),
                ),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: "Type your email prompt...",
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                bloc.add(GenerateEmailEvent(_controller.text));
              },
              child: const Text("Generate Email"),
            ),
            const SizedBox(height: 20),
            BlocBuilder<EmailBloc, EmailState>(
              builder: (context, state) {
                if (state is EmailLoaded) {
                  return Column(
                    children: [
                      Text(state.email),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          bloc.add(SaveEmailEvent(state.email));
                        },
                        child: const Text("Save Email"),
                      ),
                    ],
                  );
                } else if (state is EmailLoading) {
                  return const CircularProgressIndicator();
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}
