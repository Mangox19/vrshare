import 'package:flutter/material.dart';
import '../widgets/custom_appbar.dart';

class DevicesPage extends StatelessWidget {
  const DevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppBar(title: "Inventario de visores VR"),
      body: const Center(
        child: Text(
          "Contenido del inventario",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
