import '../entities/email_entity.dart';
import '../repositories/email_repository.dart';

class GenerateEmail {
  final EmailRepository repository;

  GenerateEmail(this.repository);

  Future<Email> call(String prompt) {
    return repository.generateEmail(prompt);
  }
}
