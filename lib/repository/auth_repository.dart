import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository{
  final FirebaseAuth _auth=FirebaseAuth.instance;
  final FirebaseFirestore _fireStore=FirebaseFirestore.instance;
  Stream<User?> get userChanges=>_auth.authStateChanges();

  Future<User?> signUp(String name, String email, String password) async {
    final result = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    User? user = result.user;

    if (user != null) {
      await user.updateDisplayName(name);
      await user.reload();
      await _fireStore.collection("users").doc(user.uid).set(
        {
          "uid": user.uid,
          "name": name,
          "email": email,
          "password":password,
        }
      );
      return _auth.currentUser;
    }
    return null;
  }
  Future<User?> logIn(String email,String password)async{
    final result=await _auth.signInWithEmailAndPassword(email: email, password: password);
    return result.user;
  }

}