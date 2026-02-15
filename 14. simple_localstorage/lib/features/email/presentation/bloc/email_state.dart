import '../../domain/entities/email_entity.dart';

abstract class EmailState {}

class EmailInitial extends EmailState {}

class EmailLoading extends EmailState {}

class EmailLoaded extends EmailState {
  final Email email;
  EmailLoaded(this.email);
}

class EmailSaved extends EmailState {}

class SavedEmailsLoaded extends EmailState {
  final List<Email> emails;
  SavedEmailsLoaded(this.emails);
}

class EmailError extends EmailState {
  final String message;
  EmailError(this.message);
}
