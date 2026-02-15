import '../entities/email_entity.dart';

abstract class EmailRepository {
  Future<Email> generateEmail(String prompt);
  Future<void> saveEmail(Email email);
  Future<List<Email>> getSavedEmails();
  Future<void> deleteEmail(int index);
}
