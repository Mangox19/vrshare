import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChecklistPage extends StatefulWidget {
  const ChecklistPage({super.key});

  @override
  State<ChecklistPage> createState() => _ChecklistPageState();
}

class _ChecklistPageState extends State<ChecklistPage> {
  String? device;
  final notesController = TextEditingController();

  Future save() async {
    if (device == null) return;

    await FirebaseFirestore.instance.collection("checklists").add({
      "deviceId": device,
      "notes": notesController.text,
      "date": DateTime.now(),
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checklist Técnico")),
      body: Column(
        children: [
          StreamBuilder(
            stream: FirebaseFirestore.instance.collection("devices").snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const CircularProgressIndicator();
              return DropdownButton<String>(
                items: snapshot.data!.docs.map((d) {
                  return DropdownMenuItem(value: d.id, child: Text(d.id));
                }).toList(),
                onChanged: (v) => setState(() => device = v),
                value: device,
              );
            },
          ),
          TextField(
            controller: notesController,
            decoration: const InputDecoration(labelText: "Notas"),
          ),
          ElevatedButton(onPressed: save, child: const Text("Guardar"))
        ],
      ),
    );
  }
}
