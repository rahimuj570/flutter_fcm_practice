import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/detail_screen.dart';
import 'package:flutter_application_1/home_screen.dart';

class FCMPractice extends StatefulWidget {
  const FCMPractice({super.key});

  @override
  State<FCMPractice> createState() => _FCMPracticeState();
}

class _FCMPracticeState extends State<FCMPractice> {
  final GlobalKey<NavigatorState> _navKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    _initFCMHandlers();
  }

  void _initFCMHandlers() async {
    // 1. Handle Terminated State (App was closed)
    RemoteMessage? initialMsg = await FirebaseMessaging.instance
        .getInitialMessage();
    if (initialMsg != null) {
      _handleNotificationClick(initialMsg);
    }

    // 2. Handle Background State (App was minimized)
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationClick);
  }

  void _handleNotificationClick(RemoteMessage msg) {
    Map<String, dynamic> data = msg.data;
    print("Notification Data: $data");

    if (data['screen'] == 'detail_screen') {
      // Use the navigator key to push the screen
      _navKey.currentState?.push(
        MaterialPageRoute(
          builder: (context) => DetailScreen(userName: data['user_name']),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(navigatorKey: _navKey, home: const HomeScreen());
  }
}
