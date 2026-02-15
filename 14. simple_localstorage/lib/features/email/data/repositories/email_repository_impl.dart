import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/email_entity.dart';
import '../../domain/repositories/email_repository.dart';
import '../../../core/network/api_client.dart';
import '../models/email_model.dart';

class EmailRepositoryImpl implements EmailRepository {
  final ApiClient apiClient;

  EmailRepositoryImpl(this.apiClient);

  @override
  Future<Email> generateEmail(String prompt) async {
    final response = await apiClient.post('/generate-draft', {
      'prompt': prompt,
      'template_type': 'Job Application',
      'tone': 'Formal',
    });
    return EmailModel.fromJson(response);
  }

  @override
  Future<void> saveEmail(Email email) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> saved = prefs.getStringList('saved_emails') ?? [];
    saved.add(jsonEncode({'subject': email.subject, 'body': email.body}));
    await prefs.setStringList('saved_emails', saved);
  }

  @override
  Future<List<Email>> getSavedEmails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> saved = prefs.getStringList('saved_emails') ?? [];
    return saved.map((e) => EmailModel.fromJson(jsonDecode(e))).toList();
  }

  @override
  Future<void> deleteEmail(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> saved = prefs.getStringList('saved_emails') ?? [];
    saved.removeAt(index);
    await prefs.setStringList('saved_emails', saved);
  }
}
