import '../../domain/entities/email_entity.dart';

class EmailModel extends Email {
  EmailModel({required super.subject, required super.body});

  factory EmailModel.fromJson(Map<String, dynamic> json) {
    return EmailModel(subject: json['subject'], body: json['body']);
  }

  Map<String, dynamic> toJson() => {'subject': subject, 'body': body};
}
