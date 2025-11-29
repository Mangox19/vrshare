import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';

class TicketService {
  final ref = FirebaseDatabase.instance.ref("tickets");

  Future<void> createTicket(String desc, File file) async {
    final upload = await FirebaseStorage.instance
      .ref("tickets/${DateTime.now().millisecondsSinceEpoch}.jpg")
      .putFile(file);

    final url = await upload.ref.getDownloadURL();

    await ref.push().set({
      "descripcion": desc,
      "photoUrl": url,
      "estado": "abierto",
      "fecha": DateTime.now().toString()
    });
  }
}
