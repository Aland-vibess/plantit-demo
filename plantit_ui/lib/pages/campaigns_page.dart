import 'package:flutter/material.dart';
import 'campaign_page.dart';

class CampaignsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Our Campaigns'),
        backgroundColor: Colors.lightGreen,
      ),
      body: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20.0),
            child: Image.asset(
              'assets/community.png',
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: [
                // List of Campaigns
                ListTile(
                  leading: Icon(Icons.park, color: Colors.green),
                  title: Text(
                    'Greener roots for Erbil',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => CampaignPage(
                              campaignName: 'Greener roots for Erbil')),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(Icons.forest, color: Colors.green),
                  title: Text(
                    'Million Oaks: Kasnazan',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => CampaignPage(
                              campaignName: 'Million Oaks: Kasnazan')),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(Icons.location_city, color: Colors.green),
                  title: Text(
                    'Citadel Green Ring',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              CampaignPage(campaignName: 'Citadel Green Ring')),
                    );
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
