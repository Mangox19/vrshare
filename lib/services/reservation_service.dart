import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ReservationService {
  final ref = FirebaseFirestore.instance.collection("reservations");

  Future<void> reserve(String deviceId, DateTime date) async {
    final user = FirebaseAuth.instance.currentUser!.uid;

    await ref.add({
      "deviceId": deviceId,
      "userId": user,
      "date": date.toIso8601String(),
      "status": "reservado",
      "created": DateTime.now().toIso8601String(),
    });
  }

  Stream<QuerySnapshot> getMyReservations() {
    final user = FirebaseAuth.instance.currentUser!.uid;
    return ref.where("userId", isEqualTo: user).snapshots();
  }
}
