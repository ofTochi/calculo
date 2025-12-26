import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DevDesc extends StatelessWidget {
  const DevDesc({super.key});

  // Helper function to open links
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Created by FG"),
        backgroundColor: Colors.deepPurple[900],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.deepPurple,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Text(
              "Let's Connect!",
              style: TextStyle(
                color: Colors.deepPurple[100],
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(color: Colors.deepPurple, height: 40),

            // Portfolio Button
            _buildLinkTile(
              icon: Icons.language,
              label: "My Website Portfolio",
              onTap: () => _launchURL("https://github.com/ofTochi"),
            ),

            // GitHub Button
            _buildLinkTile(
              icon: Icons.code,
              label: "GitHub Profile",
              onTap: () => _launchURL("https://github.com/ofTochi"),
            ),

            // WhatsApp Button
            _buildLinkTile(
              icon: Icons.chat,
              label: "Chat on WhatsApp",
              onTap: () => _launchURL(
                "https://wa.me/7089393026",
              ), // Format: https://wa.me/234...
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLinkTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.grey[900],
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurpleAccent),
        title: Text(label, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}
