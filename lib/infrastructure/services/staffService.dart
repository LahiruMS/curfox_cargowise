import 'package:firebase_messaging/firebase_messaging.dart';
import 'apiService.dart';

class StaffService {

  static String staffResource = "/admin/staff";

  static Future<String?> updateFCMToken() async {
    print("📱 Updating FCM token");
    String? firebaseToken = await FirebaseMessaging.instance.getToken();
    print("📱 Firebase token: $firebaseToken");
    Map payload = { 'fcm_token': firebaseToken };
    print("📤 FCM token payload: $payload");
    return await ApiService.put('$staffResource/fcm-token', 200, payload, onSuccess: () async {
      print("✅ FCM token updated successfully");
      return 'Success';
    });
  }
}