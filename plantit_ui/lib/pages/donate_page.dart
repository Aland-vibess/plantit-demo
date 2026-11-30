import 'package:flutter/material.dart';
import '../widgets/plant_button.dart';

class DonatePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Donate Seedlings'),
        backgroundColor: Color(0xFF1E4D36),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text('Give a seedling.\nGrow a future.',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            SizedBox(height: 24),
            TextField(
              decoration: InputDecoration(
                labelText: 'Tree species (e.g. Persian oak)',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Quantity',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            ListTile(
              leading: Icon(Icons.local_shipping, color: Colors.green),
              title: Text('Drop-off: Fri, Nov 27, 10 AM - 4 PM'),
            ),
            SizedBox(height: 16),
            PlantButton(
              label: 'Donate',
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
