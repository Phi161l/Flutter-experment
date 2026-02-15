import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/generate_email.dart';
import '../../domain/usecases/save_email.dart';
import '../../domain/entities/email_entity.dart';
import 'email_event.dart';
import 'email_state.dart';
import '../../domain/repositories/email_repository.dart';

class EmailBloc extends Bloc<EmailEvent, EmailState> {
  final GenerateEmail generateEmailUseCase;
  final SaveEmail saveEmailUseCase;
  final EmailRepository repository;

  EmailBloc({required this.generateEmailUseCase, required this.saveEmailUseCase, required this.repository})
      : super(EmailInitial()) {
    on<GenerateEmailEvent>((event, emit) async {
      emit(EmailLoading());
      try {
        final email = await generateEmailUseCase(event.prompt);
        emit(EmailLoaded(email));
      } catch (e) {
        emit(EmailError(e.toString()));
      }
    });

    on<SaveEmailEvent>((event, emit) async {
      await saveEmailUseCase(event.email);
      emit(EmailSaved());
    });

    on<LoadSavedEmailsEvent>((event, emit) async {
      final emails = await repository.getSavedEmails();
      emit(SavedEmailsLoaded(emails));
    });

    on<DeleteEmailEvent>((event, emit) async {
      await repository.deleteEmail(event.index);
      final emails = await repository.getSavedEmails();
      emit(SavedEmailsLoaded(emails));
    });
  }
}
