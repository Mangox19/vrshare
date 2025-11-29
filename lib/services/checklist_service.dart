import 'package:firebase_database/firebase_database.dart';

class ChecklistService {
  final ref = FirebaseDatabase.instance.ref("checklist");

  Future<void> save(String reservationId, Map<String, bool> data) async {
    await ref.child(reservationId).set({
      "data": data,
      "fecha": DateTime.now().toString(),
    });
  }
}
