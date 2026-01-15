// import 'package:firebase_all_services/main.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';

// class FirebaseApi {
//   // create an instance of Firebase Messaging
//   final _firebaseMessaging = FirebaseMessaging.instance;

//   // function to initialize notifications
//   Future<void> initNotifications() async {
//     //  request permission from user (will prompt user)
//     await _firebaseMessaging.requestPermission();

//     // fetch the FCM token for this device
//     final fCMToken = await _firebaseMessaging.getToken();

//     // print the token (normally u would send this to your server)
//     print("Token: " + fCMToken.toString());

//     initPushNotifications();
//   }

//   // function to handle the recieved messages
//   void handleMessage(RemoteMessage? message) {
//     // if message is null do nothing
//     if (message == null) return;

//     // navigate to new screen when message is recieved and user taps notification
//     navigatorKey.currentState?.pushNamed('/noti', arguments: message);
//   }

//   // function to initialize foreground and background settings
//   Future initPushNotifications() async {
//     // handle notifications if app was terminated and now opened
//     FirebaseMessaging.instance.getInitialMessage().then(handleMessage);

//     // attach event listeners for when a nofication opens app
//     FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);
//   }
// }



// =================================================================================
// PRODUCTION CODE
// =================================================================================

/**
 * Here is a clean, production-ready Firebase Messaging service for Android only with proper error handling and safe initialization.

This version:
✅ Works only on Android
✅ Has try/catch protection
✅ Handles null token
✅ Handles notification taps
✅ Does NOT crash your app
 */
library;




import 'dart:io';
import 'package:firebase_all_services/main.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';


class FirebaseApi {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  /// Initialize Firebase Push Notifications (Android only)
  Future<void> initNotifications() async {
    if (!Platform.isAndroid) {
      debugPrint("Firebase Messaging skipped (Not Android)");
      return;
    }

    try {
      // Get FCM token
      String? token = await _messaging.getToken();

      if (token == null) {
        debugPrint("FCM Token is null");
        return;
      }

      debugPrint("FCM Token: $token");

      // TODO: Send token to backend server here
      // await ApiService.sendToken(token);

      // Setup notification handlers
      await _initPushHandlers();

    } catch (e, stackTrace) {
      debugPrint("Firebase init error: $e");
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  /// Handle notification click
  void _handleMessage(RemoteMessage? message) async {
    if (message == null) return;

  // wait for Flutter UI to be ready
  await Future.delayed(const Duration(seconds: 1));


    try {
      navigatorKey.currentState?.pushNamed(
        '/noti',
        arguments: message,
      );
    } catch (e) {
      debugPrint("Navigation error: $e");
    }
  }

  /// Setup foreground & background handlers
  Future<void> _initPushHandlers() async {
    try {
      // App opened from terminated state
      RemoteMessage? initialMessage =
          await FirebaseMessaging.instance.getInitialMessage();

      _handleMessage(initialMessage);

      // App opened from background
      FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);

    } catch (e) {
      debugPrint("Push handler init error: $e");
    }
  }
}



/**
 * 
 * APP SETUP
 * 
 * [1] build.gradle (android/app)
 * ------------------------------
 * flutter {
    source = "../.."
}

// ADD HERE
dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")

    // Firebase BOM
    implementation(platform("com.google.firebase:firebase-bom:33.5.1"))

    // Firebase Messaging
    implementation("com.google.firebase:firebase-messaging")
}


   [2] build.gradle ((root)android/build.gradele.kts)
 * -------------------------------------------------
//  * ADD HERE
 * buildscript {
    repositories {
        google()
        mavenCentral()
    }

    dependencies {
        classpath("com.google.gms:google-services:4.4.0")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

[3] AndroidManifest.xml ()
------------------------------------
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    
    // ADD HERE
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
    
    <application
        android:label="firebase_all_services"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">

        // ADD HERE
        <meta-data
        android:name="com.google.firebase.messaging.default_notification_channel_id"
        android:value="high_importance_channel" />


        <activity
            android:name=".MainActivity"
 */
