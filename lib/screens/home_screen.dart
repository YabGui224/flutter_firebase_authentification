import 'package:flutter/material.dart';
import 'package:flutter_firebase_auth/services/firebase_auth_methods.dart';
import 'package:flutter_firebase_auth/widgets/custom_btn.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.read<FirebaseAuthMethods>().user;
    return SafeArea(
        child: Scaffold(
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Auth user Informations"),
              if (!user.isAnonymous && user.phoneNumber == null) Center(child: Text(user.email!),),
              if (!user.isAnonymous && user.phoneNumber == null) Center(child: Text(user.providerData[0].providerId),),
              if ( user.phoneNumber != null ) Center(child: Text(user.phoneNumber!),),
              if (!user.emailVerified && !user.isAnonymous)
                Center(
                    child: customBtn(title: "Verify Email", onTap: () {
                      context.read<FirebaseAuthMethods>().sendEmailVerification(context);
                    })
                ),
              const SizedBox(height: 15,),
              customBtn(title: "Sign Out", onTap: () {
                context.read<FirebaseAuthMethods>().signOut(context);
              }),
              const SizedBox(height: 15,),
              customBtn(title: "Delete Account", onTap: () {
                context.read<FirebaseAuthMethods>().deleteAccount(context);
              }),
            ],
          ),
        )
    );
  }
}
