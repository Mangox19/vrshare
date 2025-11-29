import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TicketsPage extends StatelessWidget {
  const TicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tickets de soporte")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("tickets")
            .orderBy("date", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("No hay tickets registrados"));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final t = docs[index];
              final data = t.data() as Map<String, dynamic>;

              final title = data["title"] ?? "Ticket sin título";
              final status = data["status"] ?? "pendiente"; // Valor por defecto
              final date = data["date"] ?? "";

              return Card(
                margin: const EdgeInsets.all(12),
                color: status == "cerrado" ? Colors.green[100] : Colors.orange[100],
                child: ListTile(
                  leading: const Icon(Icons.report),
                  title: Text(title),
                  subtitle: Text("Estado: $status\nFecha: $date"),
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) {
                      FirebaseFirestore.instance
                          .collection("tickets")
                          .doc(t.id)
                          .update({"status": value});
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: "pendiente", child: Text("Pendiente")),
                      PopupMenuItem(value: "proceso", child: Text("En proceso")),
                      PopupMenuItem(value: "cerrado", child: Text("Cerrado")),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
