import 'dart:js_interop';

import 'package:register_user/user/models/user.dart';
import 'package:register_user/user/repositories/user/base.dart';
import 'package:uuid/uuid.dart';
import 'package:web/web.dart';

class UserRepository implements UserBaseRepository {
  late Uuid uuid = Uuid();

  IDBDatabase? db;

  UserRepository() {
    initDb();
  }

  @override
  Future<List<User>> getAll() async {
    if (db == null) await initDb();
    IDBTransaction transaction = db!.transaction('user'.toJS, 'readonly');
    IDBObjectStore store = transaction.objectStore('user');
    IDBRequest request = store.getAll();
    await EventStreamProviders.successEvent.forTarget(request).first;
    List<User> users = <User>[];
    for (dynamic element in request.result.dartify() as List<dynamic>) {
      Map<String, dynamic> map = (element as Map<Object?, Object?>).map(
        (Object? key, dynamic value) =>
            MapEntry<String, dynamic>('$key', value as dynamic),
      );
      users.add(User.fromJson(map));
    }
    return users;
  }

  @override
  Future<User> getById(String id) async {
    if (db == null) await initDb();
    IDBTransaction transaction = db!.transaction('user'.toJS, 'readonly');
    IDBObjectStore store = transaction.objectStore('user');
    IDBIndex index = store.index('id');
    IDBRequest request = index.get(id.toJS);
    await EventStreamProviders.successEvent.forTarget(request).first;
    Map<String, dynamic> map =
        (request.result.dartify() as Map<Object?, Object?>).map(
          (Object? key, dynamic value) =>
              MapEntry<String, dynamic>('$key', value as dynamic),
        );
    return User.fromJson(map);
  }

  @override
  Future<void> initDb() async {
    IDBOpenDBRequest request = window.indexedDB.open('user', 1);
    EventStreamProviders.upgradeNeededEvent.forTarget(request).listen((
      IDBVersionChangeEvent event,
    ) {
      db = request.result as IDBDatabase;
      db!.createObjectStore('user').createIndex('id', 'id'.toJS);
    });
    await EventStreamProviders.successEvent.forTarget(request).first;
    db = request.result as IDBDatabase;
  }

  @override
  Future<String> saveLocal(User user) async {
    if (db == null) await initDb();
    IDBTransaction transaction = db!.transaction('user'.toJS, 'readwrite');
    IDBObjectStore store = transaction.objectStore('user');
    String id = user.id ?? uuid.v4();
    store.put(<String, dynamic>{...user.toJson(), 'id': id}.jsify(), id.toJS);
    return id;
  }
}
