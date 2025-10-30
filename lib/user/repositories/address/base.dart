import 'package:register_user/user/models/address.dart';

abstract class AddressBaseRepository {
  Future<void> initDb();
  Future<String> saveLocal(Address address);
  Future<List<Address>> getByIds(List<String> ids);
}
