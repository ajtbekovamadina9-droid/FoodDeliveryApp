import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/core/constants/colors.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Profile", style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(radius: 40, backgroundColor: AppColors.greyLight, child: const Icon(Icons.person, size: 40, color: Colors.grey)),
          ),
          const SizedBox(height: 12),
          const Center(child: Text("Aibekov", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          const SizedBox(height: 24),
          _buildItem(Icons.wallet, "Wallet Balance", trailing: const Text("\$120.00", style: TextStyle(fontWeight: FontWeight.bold))),
          _buildItem(Icons.dark_mode, "Dark Mode", trailing: Switch(value: false, onChanged: (v) {})),
          _buildItem(Icons.info_outline, "About Us"),
          _buildItem(Icons.language, "Language"),
          _buildItem(Icons.settings, "Settings"),
          _buildItem(Icons.logout, "Log Out", color: Colors.red),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, String title, {Widget? trailing, Color color = AppColors.textDark}) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color, fontWeight: FontWeight.w500)),
      trailing: trailing ?? const Icon(Icons.arrow_forward_ios, size: 14),
    );
  }
}