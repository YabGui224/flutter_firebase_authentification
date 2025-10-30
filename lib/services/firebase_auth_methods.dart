import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_auth/utils/showOTPDialog.dart';
import 'package:flutter_firebase_auth/utils/showSnackBar.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthMethods {
  final FirebaseAuth _auth;
  FirebaseAuthMethods(this._auth);

  final List<Map<String, String>> errorMessages = [
    {"code": "channel-error", "message": "Please fill all fields."},
    {"code": "invalid-email", "message": "The email address is badly formatted."},
    {"code": "user-not-found", "message": "No user found for this email."},
    {"code": "wrong-password", "message": "Incorrect password. Try again."},
    {"code": "email-already-in-use", "message": "This email is already associated with another account."},
    {"code": "weak-password", "message": "The password provided is too weak."},
    {"code": "user-disabled", "message": "This user account has been disabled."},
    {"code": "operation-not-allowed", "message": "This sign-in method is not allowed."},
    {"code": "too-many-requests", "message": "Too many attempts. Please try again later."},
    {"code": "invalid-credential", "message": "The supplied auth credential is malformed or expired."},
    {"code": "network-request-failed", "message": "Network error. Check your internet connection."},
    {"code": "internal-error", "message": "An internal error occurred. Please try again."},
    {"code": "missing-email", "message": "Email field cannot be empty."},
    {"code": "missing-password", "message": "Password field cannot be empty."},
    {"code": "invalid-verification-code", "message": "The verification code is invalid."},
    {"code": "invalid-verification-id", "message": "The verification ID is invalid."},
  ];

  // Get current User
  User get user => _auth.currentUser!;

  // Auth State
  Stream<User?> get authState => FirebaseAuth.instance.authStateChanges();

  // Email Sign Up
  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required BuildContext context
  }) async {
    try {
      // Creation de l'utilisateur
      await _auth.createUserWithEmailAndPassword(email: email, password: password);

      // envoi d'email a l'utilisateur pour confirmation
      await sendEmailVerification(context);
    } on FirebaseAuthException catch (e) {
      String message = errorMessages.firstWhere((msg) => msg['code'] == e.code)['message']!;
      showSnackBar(context, message);
    }
  }

  // Email verification
  Future<void> sendEmailVerification(BuildContext context) async {
    try {
      _auth.currentUser!.sendEmailVerification();
      showSnackBar(context, "Email verification sent!");
    }on FirebaseAuthException catch (e) {
      String message = errorMessages.firstWhere((msg) => msg['code'] == e.code)['message']!;
      showSnackBar(context, message);
    }
  }

  // Phone sign in
  Future<void> phoneSignIn({
      required String phoneNumber,
      required BuildContext context
    }) async {
      try {
        TextEditingController codeController = TextEditingController();
        await _auth.verifyPhoneNumber(
          phoneNumber: phoneNumber,
          verificationCompleted: (PhoneAuthCredential credential) async {
            await _auth.signInWithCredential(credential);
          },
          verificationFailed: (FirebaseAuthException e) {
            showSnackBar(context, e.message!);
          },
          codeSent: (String verificationId, int? forceResendingToken) {
            showOTPDialog(
                context: context,
                codeController: codeController,
                onPressed: () async {
                  PhoneAuthCredential credential = PhoneAuthProvider.credential(
                    verificationId:verificationId,
                    smsCode: codeController.text.trim()
                  );

                  //Sign the User
                  await _auth.signInWithCredential(credential);
                  Navigator.of(context).pop();
                }
            );

          },
          codeAutoRetrievalTimeout: (String verificationId) {  }
        );
      } on FirebaseAuthException catch (e) {
        print(e.code);
        showSnackBar(context, e.message!);
      }
  }

  // Email Login
  Future<void> loginWithEmail({
    required String email,
    required String password,
    required BuildContext context
}) async {
    try {
      // Se connecter avec l'email et le mot de passe
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      if (!_auth.currentUser!.emailVerified) {
        await sendEmailVerification(context);
      }
    } on FirebaseAuthException catch (e) {
      String message = errorMessages.firstWhere((msg) => msg['code'] == e.code)['message']!;
      print(e.code);
      showSnackBar(context, message);
    }
  }

  // Facebook login
  Future<void> loginFacebook({required BuildContext context}) async {
    try {
        final LoginResult loginResult = await FacebookAuth.instance.login(permissions: ['email','public_profile']);
        if (loginResult.status == LoginStatus.success) {
          final AccessToken accessToken = loginResult.accessToken!;
          final OAuthCredential facebookAuthCredential = FacebookAuthProvider.credential(accessToken.tokenString);

          await _auth.signInWithCredential(facebookAuthCredential);
        }

    } on FirebaseAuthException catch (e) {
      print(e.code);
      showSnackBar(context, e.message!);
    }
  }

  // Google Sign In
  Future<void> signInWithGoogle({required BuildContext context}) async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;
      if (googleAuth?.accessToken != null && googleAuth?.idToken != null) {
        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth?.accessToken,
          idToken: googleAuth?.idToken,
        );
        UserCredential userCredential = await _auth.signInWithCredential(credential);
        if (userCredential.user != null) {
          if (userCredential.additionalUserInfo!.isNewUser) {}
        }
      }

    } on FirebaseAuthException catch (e) {
      showSnackBar(context, e.message!);
    }
  }

  // Anonymous Sign In
  Future<void> signInAnonymously({required BuildContext context}) async {
    try {
      await _auth.signInAnonymously();
    } on FirebaseAuthException catch (e) {
      print(e.code);
      showSnackBar(context, e.message!);
    }
  }

  //Sign Out
  Future<void> signOut(BuildContext context) async {
    try {
      await _auth.signOut();
    } on FirebaseAuthException catch (e) {
      showSnackBar(context, e.message!);
    }
  }

  // Delete Account
  Future<void> deleteAccount(BuildContext context) async {
    try {
      await user.delete();
    } on FirebaseAuthException catch (e) {
      showSnackBar(context, e.message!);
    }
  }


}