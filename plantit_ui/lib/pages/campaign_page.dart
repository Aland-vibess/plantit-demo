import 'package:flutter/material.dart';

// Reusable Campaign Page
class CampaignPage extends StatelessWidget {
  final String campaignName;

  const CampaignPage({required this.campaignName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(campaignName),
        backgroundColor: Colors.lightGreen,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20.0),
              child: Image.asset(
                'assets/community.png',
                width: 350,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 30),
            Text(
              campaignName,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Date: Saturday, Nov 28',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              'Location: Erbil, Iraq',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Go back to Campaigns
                Navigator.pop(context);
              },
              child: Text('Back to Campaigns'),
            ),
          ],
        ),
      ),
    );
  }
}
