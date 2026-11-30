import 'package:flutter/material.dart';
import '../widgets/plant_widgets.dart';

class ImpactPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: plantAppBar(context),
      bottomNavigationBar: PlantNavBar(index: 3),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Heading
          Text('Look what we’re growing.',
              style: TextStyle(
                  fontSize: 30, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 8),
          Text('Every tree is a small act of hope. Together, they add up.',
              style: TextStyle(color: grey, fontSize: 15)),
          SizedBox(height: 20),
          // Report and filter buttons
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: forest,
              minimumSize: Size(double.infinity, 50),
            ),
            child: Text('Download report ↓'),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: filterButton('Erbil')),
              SizedBox(width: 12),
              Expanded(child: filterButton('All time')),
            ],
          ),
          SizedBox(height: 20),
          // Statistics list
          statCard('12,480', 'Trees planted', 'Across Erbil'),
          statCard('38', 'Active campaigns', 'Growing together'),
          statCard('3,260', 'Volunteers', 'Giving their time'),
          statCard('19,840', 'Seedlings donated', 'Generosity in action'),
        ],
      ),
    );
  }

  Widget filterButton(String text) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: forest,
        minimumSize: Size(0, 50),
      ),
      child: Text('$text ⌄'),
    );
  }

  Widget statCard(String number, String title, String subtitle) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: whiteCard(
        Row(
          children: [
            SizedBox(
              width: 120,
              child: Text(number, style: TextStyle(fontSize: 30, color: moss)),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle, style: TextStyle(color: grey, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
