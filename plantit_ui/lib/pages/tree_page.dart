import 'package:flutter/material.dart';
import '../widgets/plant_widgets.dart';

class TreePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: plantAppBar(context),
      bottomNavigationBar: PlantNavBar(index: 1),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Text('← My trees / GC-0184', style: TextStyle(color: moss)),
          SizedBox(height: 16),
          // Tree name
          Text('A Kurdish oak. A growing legacy.',
              style: TextStyle(
                  fontSize: 30, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 8),
          Text('Persian oak · Quercus brantii · Tree GC-0184',
              style: TextStyle(color: grey)),
          SizedBox(height: 20),
          // Update button
          PlantButton(
            label: 'Add growth update',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Growth update saved')),
              );
            },
          ),
          SizedBox(height: 20),
          // Tree photo
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset('assets/oak.png',
                height: 280, width: double.infinity, fit: BoxFit.cover),
          ),
          SizedBox(height: 30),
          // Status card
          whiteCard(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.circle, size: 10, color: moss),
                    SizedBox(width: 8),
                    Text('HEALTHY & GROWING',
                        style: TextStyle(color: moss, fontWeight: FontWeight.bold)),
                  ],
                ),
                SizedBox(height: 16),
                Text('1.2 m', style: TextStyle(fontSize: 44, color: moss)),
                Text('Current height · +40 cm since planting',
                    style: TextStyle(color: grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
