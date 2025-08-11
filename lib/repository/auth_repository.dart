import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:email_otp/email_otp.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:task11/helper/constant/constants_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/util/app_utils.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;

  Stream<User?> get userChanges => _auth.authStateChanges();

  Future<User?> signUp(String name, String email, String password) async {
    final result = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    User? user = result.user;

    if (user != null) {
      await user.updateDisplayName(name);
      await user.reload();
      await _fireStore.collection("Users").doc(user.uid).set({
        "uid": user.uid,
        "name": name,
        "email": email,
        "password": password,
      });
      print("user add successfully");
      return _auth.currentUser;
    }
    return null;
  }

  Future<User?> signIn(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return result.user;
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
      AppUtils.printMessage("${ConstantResources.OTP_SENT_FAILED}");
    }
  }

  Future<void> verifyOtp(String enteredOtp) async {
    bool isVerified = await EmailOTP.verifyOTP(otp: enteredOtp);
    if (isVerified) {
      AppUtils.printMessage("verified");
    } else {
      print("Invalid OTP");
    }
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }
}
