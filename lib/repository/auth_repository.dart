import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:email_otp/email_otp.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:task11/helper/constant/constants_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/util/app_utils.dart';

import '../helper/constant/constant_key.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;

  Stream<User?> get userChanges => _auth.authStateChanges();

  Future<User?> signUp(String name, String email, String password) async {
    try {
      final result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = result.user;

      if (user != null) {
        await user.updateDisplayName(name);
        await user.reload();

        await _fireStore
            .collection(ConstantKeys.usersCollection)
            .doc(user.uid)
            .set({
              "uid": user.uid,
              "name": name,
              "email": email,
              "createdAt": FieldValue.serverTimestamp(),
            });

        AppUtils.printMessage(ConstantResources.ACCOUNT_CREATED);
        return user;
      }
      return null;
    } on FirebaseAuthException catch (e) {
      AppUtils.printMessage("${ConstantResources.ERROR}: ${e.message}");
      return null;
    } catch (e) {
      AppUtils.printMessage("${ConstantResources.ERROR}: $e");
      return null;
    }
  }

  Future<User?> signIn(String email, String password) async {
    try {
      final result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException {
      rethrow;
    }
  }

  Future<User?> signInWithGoogle() async {
    final GoogleSignIn googleSignIn = GoogleSignIn(scopes: ['email']);

    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
    if (googleUser == null) return null;
    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await FirebaseAuth.instance.signInWithCredential(
      credential,
    );
    return userCredential.user;
  }

  Future<void> sendOtpToEmail(String email) async {
    EmailOTP.config(
      otpType: OTPType.numeric,
      expiry: DimensionsResources.INT_300000,
      emailTheme: EmailTheme.v1,
      appEmail: ConstantResources.APP_EMAIL,
      otpLength: DimensionsResources.INT_4,
    );

    bool result = await EmailOTP.sendOTP(email: email);
    if (result) {
      AppUtils.printMessage("${ConstantResources.OTP_SENT} $email");
    } else {
      AppUtils.printMessage(ConstantResources.OTP_SENT_FAILED);
    }
  }

  Future<bool> verifyOtp(String enteredOtp) async {
    bool isVerified = await EmailOTP.verifyOTP(otp: enteredOtp);
    if (isVerified) {
      return true;
    } else {
      return false;
    }
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }
}
