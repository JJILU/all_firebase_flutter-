import 'package:firebase_all_services/api/firebase_notifications/firebase_api.dart';
import 'package:firebase_all_services/api/firebase_storage/firebase_storage_service.dart';
import 'package:firebase_all_services/firebase_options.dart';
import 'package:firebase_all_services/screens/firebase_auth/email_password_screens/auth_page.dart';
import 'package:firebase_all_services/screens/firebase_auth/email_password_screens/sign_in_screen.dart';
import 'package:firebase_all_services/screens/firebase_auth/google_auth_screen/google_auth.dart';
// import 'package:firebase_all_services/screens/local_notifications_screens/home.dart';
// import 'package:firebase_all_services/screens/local_notifications_screens/local_noti_screen.dart';
import 'package:firebase_all_services/screens/local_notifications_screens/notifications.dart';
// import 'package:firebase_all_services/screens/firebase_database/todos_db.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// help navigate b/w screen easily
final navigatorKey = GlobalKey<NavigatorState>();

Future<void> firebaseBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  
  FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);

  // call firebase init
  await FirebaseApi().initNotifications();

  // init notifications
  // NotiService().initNotification();
  runApp(ChangeNotifierProvider(
    create: (context) => FirebaseStorageService(),
    child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Notifications',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // home: LocalNotiScreen(),
      // home: Home(),
      // home: TodosDb(),
      // home: StorageItems(),
      // home: GoogleAuth(),
      home:AuthPage(),
      // navigatorKey: navigatorKey,
      // routes: {
      //   '/noti': (context) => const Notifications()
      // },
    );
  }
}
