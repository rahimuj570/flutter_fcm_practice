import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/app.dart';
import 'package:flutter_application_1/fcm_service.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_application_1/local_notification_service.dart';

@pragma('vm:entry-point')
Future<void> onBackgroudNotificationHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  print("Background notification received");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FirebaseMessaging.onBackgroundMessage(onBackgroudNotificationHandler);
  FirebaseMessaging.onBackgroundMessage(onBackgroudNotificationHandler);
  String id = await FirebaseInstallations.instance.getId();
  LocalNotificationService.init();

  print('FIAM $id');
  runApp(FCMPractice());
}
