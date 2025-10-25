import 'package:flutter/material.dart';
import '../light_control_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[50],
      appBar: AppBar(
        title: const Text("🏠 Smart Light Home"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Center vertically
          crossAxisAlignment: CrossAxisAlignment.center, // Center horizontally
          children: [
            const Icon(Icons.lightbulb_circle, color: Colors.amber, size: 120),
            const SizedBox(height: 20),
            const Text(
              "Welcome to Smart Light App 💡",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const LightControlScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25)),
              ),
              child: const Text(
                "Go to Light Control",
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 50),
            // Footer Section
            Column(
              children: const [
                Text(
                  "Created by: Murtaza Ali",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                Text(
                  "SAP ID: 54769",
                  style: TextStyle(fontSize: 15),
                ),
                Text(
                  "Riphah University",
                  style: TextStyle(
                      fontSize: 15, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
