import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_provider.dart';
import '../widgets/custom_appbar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
        title: "VRShare — student",
        showBack: false,
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: Colors.deepPurple,
            ),
            onPressed: () {
              themeProvider.toggleTheme(!themeProvider.isDarkMode);
            },
          ),

          IconButton(
            icon: const Icon(Icons.person, color: Colors.deepPurple),
            onPressed: () => Navigator.pushNamed(context, "/profile"),
          ),
        ],
      ),

      body: Column(
        children: [
          const SizedBox(height: 110),

          // 🟣 Logo centrado
          Center(
            child: Image.asset(
              "assets/logo.png",
              width: 140,
              height: 140,
            ),
          ),

          const SizedBox(height: 10),

          // 🟣 Grid de opciones
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              children: [
                _menuCard(context, "Reservar visor", Icons.vrpano, "/devices"),
                _menuCard(context, "Mis préstamos", Icons.history, "/history"),
                _menuCard(context, "Reportar falla", Icons.report, "/report"),
                _menuCard(context, "Calendario", Icons.event, "/calendar"),
                _menuCard(context, "Inventario VR", Icons.inventory, "/inventory"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuCard(
      BuildContext context, String title, IconData icon, String route) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: Colors.deepPurple.withOpacity(0.08),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 45, color: Colors.deepPurple),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 15),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
