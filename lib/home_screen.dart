import 'package:firebase_in_app_messaging/firebase_in_app_messaging.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/fcm_service.dart';
import 'package:flutter_application_1/local_notification_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FcmService fcmService = FcmService();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      NotificationSettings notificationSettings = await fcmService
          .requestPermissionForFCM();
      if (notificationSettings.authorizationStatus ==
          AuthorizationStatus.authorized) {
        String? token = await FirebaseMessaging.instance.getToken();
        print(token);
      }

      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        print(message.notification?.title);
        LocalNotificationService.showNotification(
          title: message.notification!.title!,
          body: 'from local ${message.notification!.body!}',
        );
      });

      FirebaseInAppMessaging.instance.triggerEvent("test_top_banner");
    });

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Home")));
  }
}
