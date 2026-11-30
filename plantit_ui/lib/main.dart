import 'package:flutter/material.dart';
import 'pages/campaigns_page.dart';
import 'pages/register_page.dart';
import 'pages/donate_page.dart';
import 'pages/my_trees_page.dart';

void main() => runApp(PlantItApp());

class PlantItApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PlantIt App',
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/campaigns': (context) => CampaignsPage(),
        '/register': (context) => RegisterPage(),
        '/donate': (context) => DonatePage(),
        '/trees': (context) => MyTreesPage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('PlantIt - Home'),
        backgroundColor: Colors.lightGreen,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 100,
              backgroundImage: AssetImage('assets/oak.png'),
              backgroundColor: Colors.grey[200],
            ),
            SizedBox(height: 40),
            Text(
              'Welcome to PlantIt - Erbil',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            ModernButton(
              label: 'Campaigns',
              onPressed: () {
                Navigator.pushNamed(context, '/campaigns');
              },
            ),
            SizedBox(height: 10),
            ModernButton(
              label: 'Volunteer',
              onPressed: () {
                Navigator.pushNamed(context, '/register');
              },
            ),
            SizedBox(height: 10),
            ModernButton(
              label: 'Donate Seedlings',
              onPressed: () {
                Navigator.pushNamed(context, '/donate');
              },
            ),
            SizedBox(height: 10),
            ModernButton(
              label: 'My Trees',
              onPressed: () {
                Navigator.pushNamed(context, '/trees');
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ModernButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const ModernButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        elevation: 5,
        backgroundColor: Colors.lightGreen,
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
