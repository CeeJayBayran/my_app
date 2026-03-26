import 'package:flutter/material.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SYSTEM CONFIG"), centerTitle: true, elevation: 0, backgroundColor: Colors.transparent),
      body: ListView(
        padding: const EdgeInsets.all(25),
        children: [
          const Text("AUDIO QUALITY", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 12)),
          const SizedBox(height: 10),
          _buildSettingTile("Streaming Quality", "Extreme (320kbps)"),
          _buildSettingTile("Download Quality", "High (160kbps)"),
          _buildSettingTile("Equalizer", "Industrial_Preset_V2"),
          const SizedBox(height: 40),
          const Text("SYSTEM INFO", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 12)),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(15)),
            child: const Column(
              children: [
                _InfoRow("Version", "2.0.26_STABLE"),
                _InfoRow("Developer", "ADMIN_BAYRAN"),
                _InfoRow("License", "VibeStream_Open_Source"),
              ],
            ),
          ),
          const SizedBox(height: 30),
          TextButton(onPressed: () {}, child: const Text("SIGN OUT FROM ALL DEVICES", style: TextStyle(color: Colors.redAccent))),
        ],
      ),
    );
  }

  Widget _buildSettingTile(String t, String s) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(t),
      subtitle: Text(s, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: const Icon(Icons.chevron_right, size: 18),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label, val;
  const _InfoRow(this.label, this.val);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Text(val, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}