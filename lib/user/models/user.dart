import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable(explicitToJson: true)
class User {
  final String? id;
  final String name;
  final String lastname;
  final DateTime birthdate;
  final List<String> addresses;

  User({
    this.id,
    required this.name,
    required this.lastname,
    required this.birthdate,
    this.addresses = const <String>[],
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
