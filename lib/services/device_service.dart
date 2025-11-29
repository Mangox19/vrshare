import 'package:firebase_database/firebase_database.dart';

class DeviceService {
  final ref = FirebaseDatabase.instance.ref("devices");

  Future<void> assignApp(String deviceId, String appName) async {
    await ref.child(deviceId).child("apps").push().set(appName);
  }
}
