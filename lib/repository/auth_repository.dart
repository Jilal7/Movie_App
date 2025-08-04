import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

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
      await _fireStore.collection("Users").doc(user.uid).set(
        {
          "uid": user.uid,
          "name": name,
          "email": email,
          "password":password,
        }
      );
      print("user add successfully");
      return _auth.currentUser;
    }
    return null;
  }
  Future<User?> signIn(String email,String password)async{
    final result=await _auth.signInWithEmailAndPassword(email: email, password: password);
    return result.user;
  }
  Future<User?> signInWithGoogle() async {
    final GoogleSignIn googleSignIn = GoogleSignIn(
      scopes: ['email'],
    );

    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
    if (googleUser == null) return null;
    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
    return userCredential.user;
  }
  User? getCurrentUser() {
    return _auth.currentUser;
  }


}