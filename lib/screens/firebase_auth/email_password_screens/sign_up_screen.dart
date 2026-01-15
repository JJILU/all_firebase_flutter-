import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  SignUpScreen({super.key, required this.onTap});

  void Function()? onTap;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // text editing controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // sign in method
  void signUserUp() async {
    debugPrint("user signed uP");

    // show loading circle
    showDialog(
      context: context,
      builder: (ctx) {
        return Center(child: CircularProgressIndicator(color: Colors.black12));
      },
    );

    // try sign in
    try {
      // check passwords
        if (passwordController.text != confirmPasswordController.text) {
          Navigator.pop(context); // close loading
          errorMsg('Passwords do not match');
          return;
        }

    
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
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
        errorMsg('Incorrect email or password');
      }
    }
  }

  void errorMsg(String errorMsg) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(title: Text(errorMsg));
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
                    keyboardType: TextInputType.emailAddress,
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

                // confirm password textfield
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    decoration: InputDecoration(label: Text("Confirm password")),
                    controller: confirmPasswordController,
                  ),
                ),
            
                SizedBox(height: 10),
            
                // sign in button
                FilledButton(onPressed: signUserUp, child: Text("Sign Up")),

                SizedBox(height: 10),
                
                // Already a member? Sign in
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      "Already a member? ",
                      style: TextStyle(
                        color: Colors.grey[700]
                      )
                      ),
                    GestureDetector(
                      onTap: widget.onTap,
                      child: Text(
                        "Sign In",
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
