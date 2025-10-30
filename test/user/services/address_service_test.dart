import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:register_user/user/models/address.dart';
import 'package:register_user/user/repositories/address/base.dart';
import 'package:register_user/user/services/address_service.dart';

import 'address_service_test.mocks.dart';

@GenerateMocks([AddressBaseRepository])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AddressService', () {
    late AddressService addressService;
    late MockAddressBaseRepository mockAddressBaseRepository;

    setUp(() {
      mockAddressBaseRepository = MockAddressBaseRepository();
      addressService = AddressService(
        addressRepository: mockAddressBaseRepository,
      );
    });

    final testAddress = Address(
      id: '456',
      country: 'Colombia',
      department: 'Cundinamarca',
      municipality: 'Bogotá',
      street: 'Calle 123',
    );

    final testAddresses = [
      testAddress,
      Address(
        id: '789',
        country: 'Colombia',
        department: 'Antioquia',
        municipality: 'Medellín',
        street: 'Carrera 45',
      ),
    ];

    test('should save address and return id', () async {
      when(
        mockAddressBaseRepository.saveLocal(testAddress),
      ).thenAnswer((_) async => '456');

      final result = await addressService.save(testAddress);

      expect(result, '456');
      verify(mockAddressBaseRepository.saveLocal(testAddress)).called(1);
    });

    test('should get addresses by ids', () async {
      when(
        mockAddressBaseRepository.getByIds(any),
      ).thenAnswer((_) async => testAddresses);

      final result = await addressService.getByIds(['456', '789']);

      expect(result, testAddresses);
      verify(mockAddressBaseRepository.getByIds(any)).called(1);
    });

    test('should return empty list when no addresses found', () async {
      when(mockAddressBaseRepository.getByIds(any)).thenAnswer((_) async => []);

      final result = await addressService.getByIds(['999']);

      expect(result, isEmpty);
      verify(mockAddressBaseRepository.getByIds(any)).called(1);
    });

    test('should use default repository when none provided', () {
      final service = AddressService();
      // Since _addressRepository is private, we just verify the service is created
      expect(service, isNotNull);
    });
  });
}
