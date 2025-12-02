// lib/screens/my_mind.dart
// Synapse Networks v1.0 — My Private Mind
// Your personal universe. Only you can enter.

import 'package:flutter/material.dart';

class MyMind extends StatelessWidget {
  const MyMind({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "My Mind",
          style: TextStyle(color: Colors.purpleAccent),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.purpleAccent),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Neural Glow
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.purpleAccent.withOpacity(0.6),
                    Colors.transparent,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purpleAccent.withOpacity(0.4),
                    blurRadius: 100,
                    spreadRadius: 50,
                  ),
                ],
              ),
              child: const Icon(
                Icons.psychology,
                size: 120,
                color: Colors.purpleAccent,
              ),
            ),

            const SizedBox(height: 60),

            const Text(
              "Welcome to Your Mind",
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.purpleAccent,
                shadows: [Shadow(color: Colors.purpleAccent, blurRadius: 30)],
              ),
            ),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "This is your private universe.\nNo one else can enter.\nHere, your thoughts become neurons.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                  height: 1.6,
                ),
              ),
            ),

            const SizedBox(height: 80),

            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Your first neuron is being born..."),
                  ),
                );
              },
              icon: const Icon(Icons.psychology, size: 32),
              label: const Text(
                "Grow First Neuron",
                style: TextStyle(fontSize: 20),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 20,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 20,
                shadowColor: Colors.purpleAccent.withOpacity(0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
