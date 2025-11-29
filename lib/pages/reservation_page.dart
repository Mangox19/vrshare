import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ReservationPage extends StatefulWidget {
  const ReservationPage({super.key});

  @override
  State<ReservationPage> createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  String? selectedDevice;
  DateTime? selectedDate;

  Future reserve() async {
    if (selectedDevice == null || selectedDate == null) return;

    await FirebaseFirestore.instance.collection("reservations").add({
      "deviceId": selectedDevice,
      "date": selectedDate,
      "status": "pendiente",
      "user": FirebaseAuth.instance.currentUser!.uid,
      "createdAt": FieldValue.serverTimestamp(),
    });

    await FirebaseFirestore.instance
        .collection("devices")
        .doc(selectedDevice)
        .update({"status": "reservado"});

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Reserva registrada correctamente")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reservar visor")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection("devices")
                  .where("status", isEqualTo: "disponible")
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const CircularProgressIndicator();
                final docs = snapshot.data!.docs;

                return DropdownButton<String>(
                  hint: const Text("Selecciona un visor"),
                  value: selectedDevice,
                  items: docs.map((d) {
                    return DropdownMenuItem(
                      value: d.id,
                      child: Text(d.id),
                    );
                  }).toList(),
                  onChanged: (v) => setState(() => selectedDevice = v),
                );
              },
            ),
            ElevatedButton(
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                );
                if (picked != null) setState(() => selectedDate = picked);
              },
              child: const Text("Seleccionar fecha"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: reserve,
              child: const Text("Confirmar Reserva"),
            )
          ],
        ),
      ),
    );
  }
}
