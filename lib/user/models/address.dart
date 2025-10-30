import 'package:json_annotation/json_annotation.dart';

part 'address.g.dart';

@JsonSerializable(explicitToJson: true)
class Address {
  final String? id;
  final String country;
  final String department;
  final String municipality;
  final String street;
  final String? postalCode;

  Address({
    this.id,
    required this.country,
    required this.department,
    required this.municipality,
    required this.street,
    this.postalCode,
  });

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);
  Map<String, dynamic> toJson() => _$AddressToJson(this);
}
