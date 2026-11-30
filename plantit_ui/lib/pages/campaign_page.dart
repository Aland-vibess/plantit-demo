import 'package:flutter/material.dart';
import '../widgets/plant_widgets.dart';

class CampaignPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: plantAppBar(context),
      bottomNavigationBar: PlantNavBar(index: 0),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Back link
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back, size: 18, color: grey),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              Text('All campaigns / Erbil, Kurdistan Region',
                  style: TextStyle(color: grey)),
            ],
          ),
          // Campaign photo
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset('assets/community.png',
                height: 230, width: double.infinity, fit: BoxFit.cover),
          ),
          SizedBox(height: 20),
          // Campaign information
          Row(
            children: [
              Icon(Icons.circle, size: 10, color: moss),
              SizedBox(width: 8),
              Text('REGISTRATION OPEN',
                  style: TextStyle(color: moss, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 16),
          Text('Greener roots\nfor Erbil',
              style: TextStyle(
                  fontSize: 32, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 16),
          Text(
            'Help us give 60 native trees a new home. Spend a morning outdoors with neighbors.',
            style: TextStyle(fontSize: 16, color: grey, height: 1.4),
          ),
          SizedBox(height: 16),
          Text('Hosted by Green Erbil Community',
              style: TextStyle(color: moss, fontWeight: FontWeight.bold)),
          SizedBox(height: 24),
          // Date card with actions
          whiteCard(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Saturday, November 21',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('9:00 AM–12:00 PM · Erbil local time',
                    style: TextStyle(color: grey)),
                SizedBox(height: 16),
                PlantButton(
                  label: 'Volunteer',
                  onPressed: () {
                    Navigator.pushNamed(context, '/volunteer');
                  },
                ),
                SizedBox(height: 10),
                PlantButton(
                  label: 'Donate seedlings',
                  onPressed: () {
                    Navigator.pushNamed(context, '/donate');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
