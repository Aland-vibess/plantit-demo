import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('PlantIt - Explore'),
        backgroundColor: Color(0xFF1E4D36),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.park),
            onPressed: () {
              Navigator.pushNamed(context, '/trees');
            },
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20.0),
            child: Image.asset('assets/community.png',
                height: 200, fit: BoxFit.cover),
          ),
          SizedBox(height: 20),
          Text('Find your patch of green',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          campaignCard(context, 'Greener roots for Erbil',
              'Sami Abdulrahman Park · Nov 28'),
          campaignCard(context, 'Million Oaks: Kasnazan',
              'Kasnazan forest · Dec 4'),
          campaignCard(context, 'Citadel green ring',
              'Foot of Erbil Citadel · Dec 6'),
        ],
      ),
    );
  }

  Widget campaignCard(BuildContext context, String title, String info) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: Icon(Icons.forest, color: Color(0xFF2C6A4A), size: 36),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(info),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.pushNamed(context, '/campaign');
        },
      ),
    );
  }
}
