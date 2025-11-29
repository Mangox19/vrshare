import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AdminInventoryPage extends StatelessWidget {
  const AdminInventoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Inventario VR — Admin")),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => showDialog(
          context: context,
          builder: (_) => const CreateDeviceDialog(),
        ),
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection("devices").snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const CircularProgressIndicator();
          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final d = docs[i];
              return ListTile(
                title: Text(d.id),
                subtitle: Text("Estado: ${d["status"]}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () =>
                            showDialog(context: context, builder: (_) => EditDeviceDialog(id: d.id))),
                    IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () =>
                            FirebaseFirestore.instance.collection("devices").doc(d.id).delete()),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class CreateDeviceDialog extends StatefulWidget {
  const CreateDeviceDialog({super.key});
  @override
  State<CreateDeviceDialog> createState() => _CreateDeviceDialogState();
}

class _CreateDeviceDialogState extends State<CreateDeviceDialog> {
  final idController = TextEditingController();

  Future create() async {
    await FirebaseFirestore.instance.collection("devices").doc(idController.text).set({
      "status": "disponible",
      "firmware": "1.0",
      "location": "",
      "notes": "",
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Nuevo visor"),
      content: TextField(controller: idController, decoration: const InputDecoration(labelText: "ID")),
      actions: [ElevatedButton(onPressed: create, child: const Text("Guardar"))],
    );
  }
}

class EditDeviceDialog extends StatefulWidget {
  final String id;
  const EditDeviceDialog({super.key, required this.id});

  @override
  State<EditDeviceDialog> createState() => _EditDeviceDialogState();
}

class _EditDeviceDialogState extends State<EditDeviceDialog> {
  final statusController = TextEditingController();

  Future save() async {
    await FirebaseFirestore.instance
        .collection("devices")
        .doc(widget.id)
        .update({"status": statusController.text});
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Editar ${widget.id}"),
      content: TextField(controller: statusController, decoration: const InputDecoration(labelText: "Estado")),
      actions: [ElevatedButton(onPressed: save, child: const Text("Actualizar"))],
    );
  }
}
