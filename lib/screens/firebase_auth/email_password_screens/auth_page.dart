import 'package:firebase_all_services/screens/firebase_auth/email_password_screens/protected_page.dart';
import 'package:firebase_all_services/screens/firebase_auth/email_password_screens/sign_in_screen.dart';
import 'package:firebase_all_services/screens/firebase_auth/email_password_screens/signin_or_register.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (_, userStatusSnapshot) {
          //  user is logged in
          if (userStatusSnapshot.hasData) {
            return ProtectedPage();
          }
          // user is not logged in
          else {
            return SigninOrRegister();
          }
        },
      ),
    );
  }
}
