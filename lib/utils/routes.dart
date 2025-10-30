import 'package:flutter/cupertino.dart';
import 'package:flutter_firebase_auth/screens/login_email_password_screen.dart';
import 'package:flutter_firebase_auth/screens/phone_screen.dart';
import 'package:flutter_firebase_auth/screens/signup_email_password_screen.dart';

class Routes {
  static String loginEmailPassword = '/login-email-password';
  static String signUpEmailPassword = '/signup-email-password';
  static String phoneSignIn = '/phone-sign-in';

  static Map<String, WidgetBuilder> routeConfig = {
    loginEmailPassword : (context) => EmailPasswordLogin(),
    signUpEmailPassword : (context) => EmailPasswordSignup(),
    phoneSignIn : (context) => PhoneScreen(),
  };
}

