import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_auth/services/firebase_auth_methods.dart';
import 'package:flutter_firebase_auth/utils/routes.dart';
import 'package:flutter_firebase_auth/widgets/custom_btn.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  @override
  Widget build(BuildContext context) {
    //Facebook signIn
    void facebookLogin() {
      // FirebaseAuthMethods(FirebaseAuth.instance).loginFacebook(context: context);
      context.read<FirebaseAuthMethods>().loginFacebook(context: context);
    }

    // Sign In Anonymously
    void signInAnonymously() {
      context.read<FirebaseAuthMethods>().signInAnonymously(context: context);
      // FirebaseAuthMethods(FirebaseAuth.instance).signInAnonymously(context: context);
    }

    // Google SignIn
    void googleSignIn() {
      context.read<FirebaseAuthMethods>().signInWithGoogle(context: context);
    }

    return SafeArea(
      child: Scaffold(
        body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 10,),
                Text("FLUTTER FIREBASE AUTH", style: TextStyle(fontSize: 15),),
                const SizedBox(height: 40,),
                customBtn(title: "Email / Password Sign Up", onTap: () => Navigator.pushNamed(context, Routes.signUpEmailPassword) ),
                customBtn(title: "Email / Password Login", onTap: () =>  Navigator.pushNamed(context, Routes.loginEmailPassword) ),
                customBtn(title: "Phone Sign In", onTap: () => Navigator.pushNamed(context, Routes.phoneSignIn) ),
                customBtn(title: "Google Sign In", onTap: () => googleSignIn() ),
                customBtn(title: "Facebook Sign In", onTap: () => facebookLogin() ),
                customBtn(title: "Anonymous Sign In", onTap: () => signInAnonymously() ),
              ],
            )
        ),
      ),
    );
  }
}
