import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:register_user/user/models/user.dart';
import 'package:register_user/user/repositories/user/base.dart';
import 'package:register_user/user/services/user_service.dart';

import 'user_service_test.mocks.dart';

@GenerateMocks([UserBaseRepository])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('UserService', () {
    late UserService userService;
    late MockUserBaseRepository mockUserBaseRepository;

    setUp(() {
      mockUserBaseRepository = MockUserBaseRepository();
      userService = UserService(userRepository: mockUserBaseRepository);
    });

    final testUser = User(
      id: '123',
      name: 'John',
      lastname: 'Doe',
      birthdate: DateTime(1990, 1, 1),
      addresses: ['addr1'],
    );

    final testUsers = [
      testUser,
      User(
        id: '456',
        name: 'Jane',
        lastname: 'Smith',
        birthdate: DateTime(1985, 5, 15),
      ),
    ];

    test('should save user and return id', () async {
      when(
        mockUserBaseRepository.saveLocal(testUser),
      ).thenAnswer((_) async => '123');

      final result = await userService.save(testUser);

      expect(result, '123');
      verify(mockUserBaseRepository.saveLocal(testUser)).called(1);
    });

    test('should get all users', () async {
      when(mockUserBaseRepository.getAll()).thenAnswer((_) async => testUsers);

      final result = await userService.getAll();

      expect(result, testUsers);
      verify(mockUserBaseRepository.getAll()).called(1);
    });

    test('should get user by id', () async {
      when(
        mockUserBaseRepository.getById('123'),
      ).thenAnswer((_) async => testUser);

      final result = await userService.getById('123');

      expect(result, testUser);
      verify(mockUserBaseRepository.getById('123')).called(1);
    });

    test('should return null when user not found', () async {
      when(mockUserBaseRepository.getById('999')).thenAnswer((_) async => null);

      final result = await userService.getById('999');

      expect(result, isNull);
      verify(mockUserBaseRepository.getById('999')).called(1);
    });

    test('should use default repository when none provided', () {
      final service = UserService();
      expect(service.userRepository, isNotNull);
    });
  });
}
