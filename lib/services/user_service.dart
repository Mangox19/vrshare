import 'package:firebase_database/firebase_database.dart';

class UserService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref("users");

  Future<String?> getRole(String uid) async {
    final snapshot = await _db.child(uid).get();

    if (!snapshot.exists) {
      return null;
    }

    final role = snapshot.child("role").value;
    return role?.toString();
  }
}
