import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:labs_week7/features/auth/auth_service.dart';

class UserItemsService({
  required final FirebaseFirestore db,
  required final AuthService auth,
}) {
  DocumentReference<Map<String, dynamic>> get _doc =>
      db.collection('items').doc(auth.currentUser!.uid);

  Stream<List<UserItem>> get itemsStream => _doc.snapshots().map(
    (snapshot) =>
        snapshot
            .data()
            ?.values
            .cast<Map<String, dynamic>>()
            .map(UserItem.fromJson)
            .toList() ??
        [],
  );

  Future<void> addItem(String itemName) async {
    await _doc.set({
      itemName: UserItem(name: itemName, date: .now()).toJson(),
    }, SetOptions(merge: true));
  }
}

class const UserItem({
  required final String name,
  required final DateTime date,
}) {
  new fromJson(Map<String, dynamic> json)
    : this(
        name: json['name'] as String,
        date: .fromMicrosecondsSinceEpoch(json['date'] as int),
      );

  Map<String, dynamic> toJson() => {
    'name': name,
    'date': date.microsecondsSinceEpoch,
  };
}
