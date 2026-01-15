import 'package:firebase_all_services/api/firebase_auth/firebase_google_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProtectedPage extends StatefulWidget {
  const ProtectedPage({super.key});

  @override
  State<ProtectedPage> createState() => _ProtectedPageState();
}

class _ProtectedPageState extends State<ProtectedPage> {
  final _userEmail = FirebaseGoogleAuth().getCurrentUser()?.email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Protected Page'),
        actions: [
          IconButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () async {
                  await FirebaseGoogleAuth().signOut();
                  print("User signed out");
                },
                child: const Text("Google Sign Out"),
              ),

              SizedBox(height: 10),

              Text(_userEmail ?? 'No Email'),
            ],
          ),
        ),
      ),
    );
  }
}
