import 'package:flutter/material.dart';
import '../widgets/plant_button.dart';

class CampaignPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Campaign Details'),
        backgroundColor: Color(0xFF1E4D36),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20.0),
            child: Image.asset('assets/community.png',
                height: 200, fit: BoxFit.cover),
          ),
          SizedBox(height: 16),
          Text('Greener roots for Erbil',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          ListTile(
            leading: Icon(Icons.calendar_month, color: Colors.green),
            title: Text('Saturday, Nov 28 · 9:00 AM'),
          ),
          ListTile(
            leading: Icon(Icons.place, color: Colors.green),
            title: Text('Sami Abdulrahman Park, Erbil'),
          ),
          ListTile(
            leading: Icon(Icons.groups, color: Colors.green),
            title: Text('Hosted by Green Erbil Community'),
          ),
          SizedBox(height: 16),
          PlantButton(
            label: 'Volunteer',
            onPressed: () {
              Navigator.pushNamed(context, '/register');
            },
          ),
          SizedBox(height: 10),
          PlantButton(
            label: 'Donate Seedlings',
            onPressed: () {
              Navigator.pushNamed(context, '/donate');
            },
          ),
        ],
      ),
    );
  }
}
