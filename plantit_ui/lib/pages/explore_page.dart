import 'package:flutter/material.dart';
import '../widgets/plant_widgets.dart';

class ExplorePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: plantAppBar(context),
      bottomNavigationBar: PlantNavBar(index: 0),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Hero card
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: forest,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('TOGETHER, WE GROW',
                    style: TextStyle(color: tint, fontSize: 12)),
                SizedBox(height: 12),
                Text('Put down roots.\nLift up a community.',
                    style: TextStyle(color: Colors.white, fontSize: 26)),
                SizedBox(height: 12),
                Text(
                  'Support tree-planting initiatives across Erbil and the Kurdistan Region.',
                  style: TextStyle(color: tint, fontSize: 15),
                ),
                SizedBox(height: 16),
                PlantButton(
                  label: 'Find your next planting  →',
                  onPressed: () {
                    Navigator.pushNamed(context, '/campaign');
                  },
                ),
                SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset('assets/community.png',
                      height: 120, width: double.infinity, fit: BoxFit.cover),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          // Community numbers
          Row(
            children: [
              Expanded(child: stat('12,480', 'trees planted')),
              Expanded(child: stat('38', 'active campaigns')),
              Expanded(child: stat('94%', 'survival rate')),
            ],
          ),
          SizedBox(height: 24),
          Text('Find your patch of green',
              style: TextStyle(
                  fontSize: 28, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 8),
          Text('Real people. Local roots. Lasting change.',
              style: TextStyle(color: grey, fontSize: 15)),
          SizedBox(height: 20),
          // Search box
          TextField(
            decoration: InputDecoration(
              labelText: 'Search campaigns',
              hintText: 'Search by campaign or neighborhood',
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget stat(String number, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(number,
            style: TextStyle(
                fontSize: 26, color: moss, fontWeight: FontWeight.w600)),
        Text(label, style: TextStyle(fontSize: 12, color: grey)),
      ],
    );
  }
}
