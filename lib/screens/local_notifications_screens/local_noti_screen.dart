import 'package:firebase_all_services/api/local_notifications/local_notifictions_service.dart';
import 'package:flutter/material.dart';


class LocalNotiScreen extends StatelessWidget {
  const LocalNotiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        title: Text("Local Push Notifications"),
      ),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              NotiService().showNotification(
                title: "Hi Omi",
                body: "This is an awsome notification u did it",
              );
            },
            child: Text("Send Notification"),
          ),
        ),
      );
  }
}