import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatefulWidget {
  SignInScreen({super.key, required this.onTap});

  void Function()? onTap;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  // text editing controllers
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  // sign in method
  void signUserIn() async {
    debugPrint("user signed in");

    // show loading circle
    showDialog(
      context: context,
      builder: (ctx) {
        return Center(child: CircularProgressIndicator(color: Colors.black12));
      },
    );

    // try sign in
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      // pop loading circle, once sign in was successfull
      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      print("<<==============>>");
      print("ERROR OBJECT FOR FIREBASE: $e");
      print("ERROR CODE FOR FIREBASE: ${e.code}");
      print("<<==============>>");

      // pop loading circle,once error occurs
      Navigator.pop(context);

      if (e.code == 'invalid-credential') {
        wrongEmailOrPassword();
      }
    }
  }

  void wrongEmailOrPassword() {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(title: Text('Incorrect email or password'));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: .min,
              children: [
                // email textfield
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    decoration: InputDecoration(label: Text("Enter email")),
                    controller: emailController,
                  ),
                ),
            
                // password textfield
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    decoration: InputDecoration(label: Text("Enter password")),
                    controller: passwordController,
                  ),
                ),
            
                SizedBox(height: 10),
            
                // sign in button
                FilledButton(onPressed: signUserIn, child: Text("Sign In")),

                SizedBox(height: 10),
                
                // not a member? register now
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      "Not a member? ",
                      style: TextStyle(
                        color: Colors.grey[700]
                      )
                      ),
                    GestureDetector(
                      onTap: widget.onTap,
                      child: Text(
                        "Register Now",
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold
                        ),
                      ))

                ],)

              ],
            ),
          ),
        ),
      ),
    );
  }
}
