import '../../domain/entities/email_entity.dart';

abstract class EmailEvent {}

class GenerateEmailEvent extends EmailEvent {
  final String prompt;
  GenerateEmailEvent(this.prompt);
}

class SaveEmailEvent extends EmailEvent {
  final Email email;
  SaveEmailEvent(this.email);
}

class LoadSavedEmailsEvent extends EmailEvent {}

class DeleteEmailEvent extends EmailEvent {
  final int index;
  DeleteEmailEvent(this.index);
}
