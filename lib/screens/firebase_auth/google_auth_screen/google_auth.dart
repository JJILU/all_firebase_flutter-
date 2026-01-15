import 'package:firebase_all_services/api/firebase_auth/firebase_google_auth.dart';
import 'package:flutter/material.dart';

class GoogleAuth extends StatefulWidget {
  const GoogleAuth({super.key});

  @override
  State<GoogleAuth> createState() => _GoogleAuthState();
}

class _GoogleAuthState extends State<GoogleAuth> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            Text(FirebaseGoogleAuth().getCurrentUser()?.email.toString() ?? "No Email"),
            ElevatedButton(
              onPressed: () => FirebaseGoogleAuth().signInWithGoogle(),
              // onPressed: ,
              child: Text("Google Sign In")),
          ],
        ),
      ),
    );
  }
}