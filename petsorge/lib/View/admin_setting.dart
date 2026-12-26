import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controller/admin_controller.dart';

class AdminSettingsView extends StatelessWidget {
  const AdminSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AdminController>(context);
    final isDark = controller.isDarkMode;
    final bgColor = isDark ? Colors.grey[850]! : Colors.white;

    return Container(
      color: bgColor,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("⚙ Settings",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          ListTile(
            title: const Text("Dark Mode"),
            trailing: Switch(
              value: controller.isDarkMode,
              onChanged: (_) => controller.toggleDarkMode(),
            ),
          ),
          const Divider(),
          ListTile(
            title: const Text("Admin Email"),
            subtitle: const Text("admin@petcare.com"),
            trailing: Icon(Icons.email, color: isDark ? Colors.white : Colors.black54),
          ),
          ListTile(
            title: const Text("App Version"),
            subtitle: const Text("v1.0.0"),
            trailing: Icon(Icons.info_outline, color: isDark ? Colors.white : Colors.black54),
          ),
        ],
      ),
    );
  }
}