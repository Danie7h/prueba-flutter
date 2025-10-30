// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Address _$AddressFromJson(Map<String, dynamic> json) => Address(
  id: json['id'] as String?,
  country: json['country'] as String,
  department: json['department'] as String,
  municipality: json['municipality'] as String,
  street: json['street'] as String,
  postalCode: json['postalCode'] as String?,
);

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
  'id': instance.id,
  'country': instance.country,
  'department': instance.department,
  'municipality': instance.municipality,
  'street': instance.street,
  'postalCode': instance.postalCode,
};
