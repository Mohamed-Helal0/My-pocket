import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference _userCollection(String uid) =>
      _db.collection('users').doc(uid).collection('data');

  Future<DocumentReference> addDocument(String uid, String collection,
      Map<String, dynamic> data) {
    return _userCollection(uid).doc(collection).collection('items').add(data);
  }

  Stream<QuerySnapshot> streamCollection(
          String uid, String collection) =>
      _userCollection(uid).doc(collection).collection('items').snapshots();

  Future<void> updateDocument(String uid, String collection,
      String docId, Map<String, dynamic> data) {
    return _userCollection(uid)
        .doc(collection)
        .collection('items')
        .doc(docId)
        .update(data);
  }

  Future<void> deleteDocument(String uid, String collection,
      String docId) {
    return _userCollection(uid)
        .doc(collection)
        .collection('items')
        .doc(docId)
        .delete();
  }

  // add more helpers for update/delete as needed
}
