import 'package:flutter_test/flutter_test.dart';
import 'package:register_user/user/models/user.dart';

void main() {
  group('User Model', () {
    test('should create User with required fields', () {
      final user = User(
        name: 'John',
        lastname: 'Doe',
        birthdate: DateTime(1990, 1, 1),
      );

      expect(user.name, 'John');
      expect(user.lastname, 'Doe');
      expect(user.birthdate, DateTime(1990, 1, 1));
      expect(user.id, isNull);
      expect(user.addresses, isEmpty);
    });

    test('should create User with all fields', () {
      final user = User(
        id: '123',
        name: 'Jane',
        lastname: 'Smith',
        birthdate: DateTime(1985, 5, 15),
        addresses: ['addr1', 'addr2'],
      );

      expect(user.id, '123');
      expect(user.name, 'Jane');
      expect(user.lastname, 'Smith');
      expect(user.birthdate, DateTime(1985, 5, 15));
      expect(user.addresses, ['addr1', 'addr2']);
    });

    test('should serialize to JSON correctly', () {
      final user = User(
        id: '123',
        name: 'John',
        lastname: 'Doe',
        birthdate: DateTime(1990, 1, 1),
        addresses: ['addr1'],
      );

      final json = user.toJson();

      expect(json['id'], '123');
      expect(json['name'], 'John');
      expect(json['lastname'], 'Doe');
      expect(json['birthdate'], '1990-01-01T00:00:00.000');
      expect(json['addresses'], ['addr1']);
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'id': '123',
        'name': 'John',
        'lastname': 'Doe',
        'birthdate': '1990-01-01T00:00:00.000',
        'addresses': ['addr1'],
      };

      final user = User.fromJson(json);

      expect(user.id, '123');
      expect(user.name, 'John');
      expect(user.lastname, 'Doe');
      expect(user.birthdate, DateTime(1990, 1, 1));
      expect(user.addresses, ['addr1']);
    });

    test('should handle null id in JSON deserialization', () {
      final json = {
        'name': 'John',
        'lastname': 'Doe',
        'birthdate': '1990-01-01T00:00:00.000',
        'addresses': [],
      };

      final user = User.fromJson(json);

      expect(user.id, isNull);
      expect(user.name, 'John');
      expect(user.lastname, 'Doe');
      expect(user.birthdate, DateTime(1990, 1, 1));
      expect(user.addresses, isEmpty);
    });
  });
}
