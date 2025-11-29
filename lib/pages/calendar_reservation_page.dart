import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CalendarReservationPage extends StatelessWidget {
  const CalendarReservationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calendario de reservas")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("reservations")
            .orderBy("date")
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const CircularProgressIndicator();
          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final r = docs[index];
              return ListTile(
                leading: const Icon(Icons.calendar_today),
                title: Text("Visor: ${r["deviceId"]}"),
                subtitle: Text("${r["date"].toDate()} — ${r["status"]}"),
              );
            },
          );
        },
      ),
    );
  }
}
