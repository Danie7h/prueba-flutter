import 'dart:convert';

import 'package:path_provider/path_provider.dart';
import 'package:register_user/user/models/user.dart';
import 'package:register_user/user/repositories/user/base.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:uuid/uuid.dart';

class UserRepository implements UserBaseRepository {
  late final String? dataBaseLocal;
  Database? db;

  static const Uuid uuid = Uuid();

  UserRepository({this.dataBaseLocal}) {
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
    CREATE TABLE IF NOT EXISTS user (
      uuid VARCHAR(255) PRIMARY KEY,
      data json
    );
    ''');
  }

  @override
  Future<String> saveLocal(User user) async {
    if (db == null) await initDb();
    String id = user.id ?? uuid.v4();
    db?.execute('''INSERT OR REPLACE INTO user (uuid, data) VALUES (
      '$id', '${jsonEncode(user.toJson())}'
    ) ON CONFLICT (uuid) DO UPDATE SET data = '${jsonEncode(user.toJson())}'; 
    ''');
    return id;
  }

  @override
  Future<List<User>> getAll() async {
    if (db == null) await initDb();
    final ResultSet resultSet = db!.select('SELECT uuid, data FROM user');
    return resultSet
        .map(
          (Row row) => User.fromJson(<String, dynamic>{
            ...jsonDecode(row['data'] as String),
            'id': row['uuid'],
          }),
        )
        .toList();
  }

  @override
  Future<User> getById(String id) async {
    if (db == null) await initDb();
    final ResultSet resultSet = db!.select(
      'SELECT uuid, data FROM user WHERE uuid = ?',
      <Object?>[id],
    );
    return resultSet
        .map(
          (Row row) => User.fromJson(<String, dynamic>{
            ...jsonDecode(row['data'] as String),
            'id': row['uuid'],
          }),
        )
        .first;
  }
}
