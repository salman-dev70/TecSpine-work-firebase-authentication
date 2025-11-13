import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth_demo/models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  // create user document
  Future<void> createUser(UserModel user) async {
    await firebaseFirestore.collection('users').doc(user.uid).set(user.toMap());
  }

  // get user data buy uid
  Future<UserModel> getUser(String uid) async {
    DocumentSnapshot doc =
        await firebaseFirestore.collection('users').doc(uid).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data() as Map<String, dynamic>);
    } else {
      throw Exception('User not Found');
    }
  }

  // update user name
  Future<void> updateName({
    required String uid,
    required String userName,
  }) async {
    await firebaseFirestore.collection('users').doc(uid).update({
      'userName': userName,
    });
  }

  //check if user exist
  Future<bool> userExists(String uid) async {
    DocumentSnapshot doc =
        await firebaseFirestore.collection('users').doc(uid).get();
    return doc.exists;
  }
}
