import '../entities/email_entity.dart';
import '../repositories/email_repository.dart';

class SaveEmail {
  final EmailRepository repository;

  SaveEmail(this.repository);

  Future<void> call(Email email) {
    return repository.saveEmail(email);
  }
}
