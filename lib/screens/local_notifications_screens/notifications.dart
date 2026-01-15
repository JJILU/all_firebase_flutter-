import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    final message = ModalRoute.of(context)!.settings.arguments as RemoteMessage;
    return Scaffold(
      appBar: AppBar(title: Text("Firebase Push Notifications")),
      body:Center(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (message.notification?.title != null)
            Text(
              message.notification!.title!,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

          const SizedBox(height: 12),

          if (message.notification?.body != null)
            Text(
              message.notification!.body!,
              textAlign: TextAlign.center,
            ),

          const SizedBox(height: 12),

          if (message.notification?.android?.imageUrl != null)
            Image.network(message.notification!.android!.imageUrl!, width: 70,height: 70,),

          const SizedBox(height: 12),

          Text("Data: ${message.data}"),
        ],
      ),
    ),
  ),
    );
  }
}
