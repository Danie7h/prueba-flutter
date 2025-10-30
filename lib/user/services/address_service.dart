import 'package:register_user/user/repositories/address/app.dart'
    if (dart.library.html) 'package:register_user/user/repositories/address/web.dart'
    as repository;
import 'package:register_user/user/models/address.dart';
import 'package:register_user/user/repositories/address/base.dart';

class AddressService {
  late AddressBaseRepository _addressRepository;

  AddressService({AddressBaseRepository? addressRepository}) {
    _addressRepository = addressRepository ?? repository.AddressRepository();
  }

  Future<String> save(Address address) async =>
      await _addressRepository.saveLocal(address);
  Future<List<Address>> getByIds(List<String> ids) async =>
      await _addressRepository.getByIds(ids);
}
