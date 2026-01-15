import 'package:firebase_all_services/screens/firebase_auth/email_password_screens/sign_in_screen.dart';
import 'package:firebase_all_services/screens/firebase_auth/email_password_screens/sign_up_screen.dart';
import 'package:flutter/material.dart';

class SigninOrRegister extends StatefulWidget {
  const SigninOrRegister({super.key});

  @override
  State<SigninOrRegister> createState() => _SigninOrRegisterState();
}

class _SigninOrRegisterState extends State<SigninOrRegister> {
  //  initially show login page
  bool showLoginPage = true;

  // toggle between login and register page
  void togglePages() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      return SignInScreen(onTap: togglePages);
    } else {
      return SignUpScreen(onTap: togglePages);
    }
  }
}
