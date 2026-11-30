import 'package:flutter/material.dart';
import '../widgets/plant_widgets.dart';

class SignUpPage extends StatefulWidget {
  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  String role = 'Volunteer';
  bool agree = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: plantAppBar(context),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          whiteCard(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Heading
                Text('Let’s grow together.',
                    style: TextStyle(
                        fontSize: 28, fontWeight: FontWeight.bold, color: forest)),
                SizedBox(height: 8),
                Text('Create your free PlantIt account.',
                    style: TextStyle(color: grey)),
                SizedBox(height: 20),
                // Role choice
                Text('I’m joining as', style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 10),
                Row(
                  children: [
                    roleBox('Volunteer', 'Plant & care'),
                    SizedBox(width: 8),
                    roleBox('Donor', 'Give seedlings'),
                    SizedBox(width: 8),
                    roleBox('Organization', 'Lead campaigns'),
                  ],
                ),
                SizedBox(height: 20),
                // Input fields
                formField('Full name', 'Your full name'),
                formField('Email address', 'you@example.com'),
                formField('Password', 'Create a password · 8+ characters',
                    hidden: true),
                // Terms and button
                Row(
                  children: [
                    Checkbox(
                      value: agree,
                      onChanged: (value) {
                        setState(() {
                          agree = value!;
                        });
                      },
                    ),
                    Expanded(
                      child: Text('I agree to the Terms of Service and Privacy Policy.',
                          style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
                PlantButton(
                  label: 'Create account',
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget roleBox(String title, String subtitle) {
    bool selected = role == title;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            role = title;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? tint : cream,
            border: Border.all(color: selected ? moss : tint),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Text(title,
                  style: TextStyle(color: forest, fontWeight: FontWeight.bold)),
              Text(subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11, color: grey)),
            ],
          ),
        ),
      ),
    );
  }
}
