

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseGoogleAuth {
  //  instance of firebase auth
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Get current user
  User? getCurrentUser() {
    return _firebaseAuth.currentUser;
  }

  Future<UserCredential> signInWithGoogle() async {
    // begin interactive sign in process (pop-up to obtain auth details)
    final GoogleSignInAccount? gUser = await GoogleSignIn().signIn();
    

    // obtain auth details from request
    final GoogleSignInAuthentication gAuth = await gUser!.authentication;

    // create a new credential for user
    final credential = GoogleAuthProvider.credential(
      accessToken: gAuth.accessToken,
      idToken: gAuth.idToken,
    );

    // finally, sig in
    // return await FirebaseAuth.instance.signInWithCredential(credential);
    // OR
    return await _firebaseAuth.signInWithCredential(credential);
  }


  // 🔴 Sign out from Google + Firebase
  Future<void> signOut() async {
    await _googleSignIn.signOut();        // Google sign out
    await _firebaseAuth.signOut();        // Firebase sign out
  }
}
