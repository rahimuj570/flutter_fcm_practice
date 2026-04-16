import 'package:firebase_messaging/firebase_messaging.dart';

class FcmService {
  static final FcmService _instance = FcmService._();
  factory FcmService() => _instance;
  FcmService._();

  Future<NotificationSettings> requestPermissionForFCM() async {
    NotificationSettings notificationSettings = await FirebaseMessaging.instance
        .requestPermission();
    return notificationSettings;
  }
}
