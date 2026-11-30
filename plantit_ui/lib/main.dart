import 'package:flutter/material.dart';
import 'pages/welcome_page.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/campaign_page.dart';
import 'pages/register_page.dart';
import 'pages/donate_page.dart';
import 'pages/my_trees_page.dart';

void main() => runApp(PlantItApp());

class PlantItApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PlantIt',
      theme: ThemeData(
        colorSchemeSeed: Color(0xFF1E4D36),
        scaffoldBackgroundColor: Color(0xFFF5F3EA),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => WelcomePage(),
        '/login': (context) => LoginPage(),
        '/home': (context) => HomePage(),
        '/campaign': (context) => CampaignPage(),
        '/register': (context) => RegisterPage(),
        '/donate': (context) => DonatePage(),
        '/trees': (context) => MyTreesPage(),
      },
    );
  }
}
