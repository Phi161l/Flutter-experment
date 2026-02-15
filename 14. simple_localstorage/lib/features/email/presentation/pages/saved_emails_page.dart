import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/email_bloc.dart';

class SavedEmailsPage extends StatelessWidget {
  const SavedEmailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EmailBloc>();

    return Scaffold(
      appBar: AppBar(title: const Text("Saved Emails")),
      body: BlocBuilder<EmailBloc, EmailState>(
        builder: (context, state) {
          final emails = bloc.savedEmails;
          if (emails.isEmpty) {
            return const Center(child: Text("No saved emails yet."));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: emails.length,
            itemBuilder: (_, index) {
              final email = emails[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  title: Text(email),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      bloc.add(DeleteEmailEvent(email));
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
