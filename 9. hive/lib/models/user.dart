import 'package:hive/hive.dart';

part 'user.g.dart'; // generated file

@HiveType(typeId: 0)
class User {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final int age;

  User({required this.name, required this.age});
}
