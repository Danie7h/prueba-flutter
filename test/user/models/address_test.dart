import 'package:flutter_test/flutter_test.dart';
import 'package:register_user/user/models/address.dart';

void main() {
  group('Address Model', () {
    test('should create Address with required fields', () {
      final address = Address(
        country: 'Colombia',
        department: 'Cundinamarca',
        municipality: 'Bogotá',
        street: 'Calle 123',
      );

      expect(address.country, 'Colombia');
      expect(address.department, 'Cundinamarca');
      expect(address.municipality, 'Bogotá');
      expect(address.street, 'Calle 123');
      expect(address.id, isNull);
      expect(address.postalCode, isNull);
    });

    test('should create Address with all fields', () {
      final address = Address(
        id: '456',
        country: 'Colombia',
        department: 'Antioquia',
        municipality: 'Medellín',
        street: 'Carrera 45',
        postalCode: '050001',
      );

      expect(address.id, '456');
      expect(address.country, 'Colombia');
      expect(address.department, 'Antioquia');
      expect(address.municipality, 'Medellín');
      expect(address.street, 'Carrera 45');
      expect(address.postalCode, '050001');
    });

    test('should serialize to JSON correctly', () {
      final address = Address(
        id: '456',
        country: 'Colombia',
        department: 'Cundinamarca',
        municipality: 'Bogotá',
        street: 'Calle 123',
        postalCode: '110111',
      );

      final json = address.toJson();

      expect(json['id'], '456');
      expect(json['country'], 'Colombia');
      expect(json['department'], 'Cundinamarca');
      expect(json['municipality'], 'Bogotá');
      expect(json['street'], 'Calle 123');
      expect(json['postalCode'], '110111');
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'id': '456',
        'country': 'Colombia',
        'department': 'Cundinamarca',
        'municipality': 'Bogotá',
        'street': 'Calle 123',
        'postalCode': '110111',
      };

      final address = Address.fromJson(json);

      expect(address.id, '456');
      expect(address.country, 'Colombia');
      expect(address.department, 'Cundinamarca');
      expect(address.municipality, 'Bogotá');
      expect(address.street, 'Calle 123');
      expect(address.postalCode, '110111');
    });

    test('should handle null id and postalCode in JSON deserialization', () {
      final json = {
        'country': 'Colombia',
        'department': 'Cundinamarca',
        'municipality': 'Bogotá',
        'street': 'Calle 123',
      };

      final address = Address.fromJson(json);

      expect(address.id, isNull);
      expect(address.country, 'Colombia');
      expect(address.department, 'Cundinamarca');
      expect(address.municipality, 'Bogotá');
      expect(address.street, 'Calle 123');
      expect(address.postalCode, isNull);
    });
  });
}
