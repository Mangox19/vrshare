import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class ReportFaultPage extends StatefulWidget {
  const ReportFaultPage({super.key});

  @override
  State<ReportFaultPage> createState() => _ReportFaultPageState();
}

class _ReportFaultPageState extends State<ReportFaultPage> {
  File? image;
  final descController = TextEditingController();

  Future pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.camera);
    if (picked != null) {
      setState(() => image = File(picked.path));
    }
  }

  Future sendTicket() async {
    if (image == null || descController.text.isEmpty) return;

    final upload = await FirebaseStorage.instance
        .ref("tickets/${DateTime.now().millisecondsSinceEpoch}.jpg")
        .putFile(image!);

    final url = await upload.ref.getDownloadURL();

    await FirebaseFirestore.instance.collection("tickets").add({
      "description": descController.text,
      "photo": url,
      "status": "abierto",
      "date": DateTime.now().toString(),
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reportar falla")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: "Descripción del problema",
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Tomar Foto"),
            ),
            if (image != null) Image.file(image!, height: 200),
            const Spacer(),
            ElevatedButton(
              onPressed: sendTicket,
              child: const Text("Enviar reporte"),
            ),
          ],
        ),
      ),
    );
  }
}
