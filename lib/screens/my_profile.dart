// lib/screens/my_profile.dart
// Synapse Networks v0.6 — Clean & Elegant Design

import 'package:flutter/material.dart';
import 'package:synapse/routes.dart';

class MyProfile extends StatelessWidget {
  const MyProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "My Mind",
          style: TextStyle(color: Colors.cyanAccent),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),

            // Profile Avatar — Smaller & Elegant
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.cyanAccent.withOpacity(0.2),
              child: const Icon(
                Icons.psychology,
                size: 70,
                color: Colors.cyanAccent,
              ),
            ),

            const SizedBox(height: 24),

            // Username — Clean & Bold
            const Text(
              "@dexter",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.cyanAccent,
                letterSpacing: 1.5,
              ),
            ),

            const SizedBox(height: 12),

            // Synapse Counter — Minimal & Modern
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.cyanAccent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.cyanAccent.withOpacity(0.4)),
              ),
              child: const Text(
                "12,847 Synapses",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.cyanAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 60),

            // My Mind Button — Clean & Compact
            _mindCard(
              context,
              title: "My Mind",
              subtitle: "Your private universe — only you can enter",
              icon: Icons.psychology,
              color: Colors.deepPurple,
              onTap: () => Navigator.pushNamed(context, AppRoutes.myMind),
            ),

            const SizedBox(height: 24),

            // Universal Mind Button
            _mindCard(
              context,
              title: "Universal Mind",
              subtitle: "Collective consciousness",
              icon: Icons.public,
              color: Colors.cyan,
              onTap: () => _showSoon(context, "Universal Mind"),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _mindCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.4)),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white54,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("$feature coming soon..."),
        backgroundColor: Colors.cyan.withOpacity(0.2),
      ),
    );
  }
}
