import 'package:flutter/material.dart';
import 'pages/explore_page.dart';
import 'pages/campaign_page.dart';
import 'pages/signup_page.dart';
import 'pages/volunteer_page.dart';
import 'pages/donate_page.dart';
import 'pages/tree_page.dart';
import 'pages/care_page.dart';
import 'pages/impact_page.dart';

void main() => runApp(PlantItApp());

class PlantItApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PlantIt',
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: '/signup',
      routes: {
        '/': (context) => ExplorePage(),
        '/campaign': (context) => CampaignPage(),
        '/signup': (context) => SignUpPage(),
        '/volunteer': (context) => VolunteerPage(),
        '/donate': (context) => DonatePage(),
        '/tree': (context) => TreePage(),
        '/care': (context) => CarePage(),
        '/impact': (context) => ImpactPage(),
      },
    );
  }
}
