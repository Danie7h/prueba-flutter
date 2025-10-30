import 'dart:js_interop';

import 'package:register_user/user/models/address.dart';
import 'package:register_user/user/repositories/address/base.dart';
import 'package:uuid/uuid.dart';
import 'package:web/web.dart';

class AddressRepository implements AddressBaseRepository {
  late Uuid uuid = Uuid();

  IDBDatabase? db;

  AddressRepository() {
    initDb();
  }

  @override
  Future<List<Address>> getByIds(List<String> ids) async {
    if (db == null) await initDb();
    List<Address> addresses = <Address>[];
    for (String id in ids) {
      IDBTransaction transaction = db!.transaction('address'.toJS, 'readonly');
      IDBObjectStore store = transaction.objectStore('address');
      IDBRequest request = store.get(id.toJS);
      await EventStreamProviders.successEvent.forTarget(request).first;
      if (request.result != null) {
        Map<String, dynamic> map =
            (request.result.dartify() as Map<Object?, Object?>).map(
              (Object? key, dynamic value) =>
                  MapEntry<String, dynamic>('$key', value as dynamic),
            );
        addresses.add(Address.fromJson(map));
      }
    }
    return addresses;
  }

  @override
  Future<void> initDb() async {
    IDBOpenDBRequest request = window.indexedDB.open('address', 1);
    EventStreamProviders.upgradeNeededEvent.forTarget(request).listen((
      IDBVersionChangeEvent event,
    ) {
      db = request.result as IDBDatabase;
      db!.createObjectStore('address').createIndex('id', 'id'.toJS);
    });
    await EventStreamProviders.successEvent.forTarget(request).first;
    db = request.result as IDBDatabase;
  }

  @override
  Future<String> saveLocal(Address address) async {
    if (db == null) await initDb();
    String id = address.id ?? uuid.v4();
    IDBTransaction transaction = db!.transaction('address'.toJS, 'readwrite');
    IDBObjectStore store = transaction.objectStore('address');
    store.put(
      <String, dynamic>{...address.toJson(), 'id': id}.jsify(),
      id.toJS,
    );
    return id;
  }
}
