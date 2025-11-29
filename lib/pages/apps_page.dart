import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AppsPage extends StatefulWidget {
  const AppsPage({super.key});

  @override
  State<AppsPage> createState() => _AppsPageState();
}

class _AppsPageState extends State<AppsPage> {
  final appController = TextEditingController();

  Future<void> addApp(String deviceId) async {
    if (appController.text.isEmpty) return;

    await FirebaseFirestore.instance
        .collection("devices")
        .doc(deviceId)
        .update({
      "apps": FieldValue.arrayUnion([appController.text])
    });

    appController.clear();
    Navigator.pop(context);
  }

  void showAddDialog(String deviceId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Agregar aplicación"),
        content: TextField(
          controller: appController,
          decoration: const InputDecoration(labelText: "Nombre de la app"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () => addApp(deviceId),
            child: const Text("Agregar"),
          ),
        ],
      ),
    );
  }

  Future removeApp(String deviceId, String app) async {
    await FirebaseFirestore.instance
        .collection("devices")
        .doc(deviceId)
        .update({
      "apps": FieldValue.arrayRemove([app])
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Apps instaladas en visores VR")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection("devices").snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final dev = docs[index];
              final List apps = dev.data().containsKey("apps") ? List.from(dev["apps"]) : [];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ExpansionTile(
                  title: Text("Visor: ${dev.id}"),
                  subtitle: Text("Apps instaladas: ${apps.length}"),
                  children: [
                    if (apps.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Text("No hay apps instaladas"),
                      ),
                    for (final a in apps)
                      ListTile(
                        title: Text(a),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => removeApp(dev.id, a),
                        ),
                      ),
                    const Divider(),
                    TextButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text("Agregar app"),
                      onPressed: () => showAddDialog(dev.id),
                    ),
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
