import 'dart:convert';

import 'package:path_provider/path_provider.dart';
import 'package:register_user/user/models/address.dart';
import 'package:register_user/user/repositories/address/base.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:uuid/uuid.dart';

class AddressRepository implements AddressBaseRepository {
  late final String? dataBaseLocal;
  Database? db;
  static const Uuid uuid = Uuid();

  AddressRepository({this.dataBaseLocal}) {
    initDb();
  }

  @override
  Future<void> initDb() async {
    db = sqlite3.open(
      <String>[
        (await getApplicationDocumentsDirectory()).path,
        (dataBaseLocal ?? 'local.db'),
      ].join('/'),
    );
    db?.execute('''
    CREATE TABLE IF NOT EXISTS address (
      uuid VARCHAR(255) PRIMARY KEY,
      data json
    );
    ''');
  }

  @override
  Future<String> saveLocal(Address address) async {
    if (db == null) await initDb();
    String id = address.id ?? uuid.v4();
    db?.execute('''INSERT OR REPLACE INTO address (uuid, data) VALUES (
      '$id', '${jsonEncode(address.toJson())}'
    ) ON CONFLICT (uuid) DO UPDATE SET data = '${jsonEncode(address.toJson())}'; 
    ''');
    return id;
  }

  @override
  Future<List<Address>> getByIds(List<String> ids) async {
    if (db == null) await initDb();
    final ResultSet resultSet = db!.select('''
    SELECT * FROM address WHERE uuid in ('${ids.join("','")}');
    ''');
    return resultSet
        .map(
          (Row row) => Address.fromJson(<String, dynamic>{
            ...jsonDecode(row['data']),
            'id': row['uuid'],
          }),
        )
        .toList();
  }
}
