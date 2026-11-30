import 'package:flutter/material.dart';

class MyTreesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Trees'),
        backgroundColor: Colors.lightGreen,
      ),
      body: ListView(
        children: [
          // List of Trees
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/oak.png'),
            ),
            title: Text(
              'Persian Oak',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Height: 1.2 m - Healthy'),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/oak.png'),
            ),
            title: Text(
              'Wild Pistachio',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Height: 0.7 m - Needs water'),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/oak.png'),
            ),
            title: Text(
              'Olive Tree',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Height: 1.5 m - Healthy'),
          ),
        ],
      ),
    );
  }
}
