import 'package:flutter/material.dart';
import '../widgets/plant_button.dart';

class WelcomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1E4D36),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Row(
              children: [
                Icon(Icons.eco, color: Colors.white),
                SizedBox(width: 8),
                Text('PlantIt',
                    style: TextStyle(color: Colors.white, fontSize: 22)),
              ],
            ),
            SizedBox(height: 30),
            ClipRRect(
              borderRadius: BorderRadius.circular(20.0),
              child: Image.asset('assets/community.png',
                  height: 280, width: double.infinity, fit: BoxFit.cover),
            ),
            SizedBox(height: 30),
            Text(
              'Put down roots.\nLift up a community.',
              style: TextStyle(color: Colors.white, fontSize: 30),
            ),
            SizedBox(height: 12),
            Text(
              'Plant native trees with your neighbors in Erbil.',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            Spacer(),
            PlantButton(
              label: 'Get Started',
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              },
            ),
          ],
        ),
      ),
    );
  }
}
