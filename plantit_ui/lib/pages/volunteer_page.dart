import 'package:flutter/material.dart';
import '../widgets/plant_widgets.dart';

class VolunteerPage extends StatefulWidget {
  @override
  _VolunteerPageState createState() => _VolunteerPageState();
}

class _VolunteerPageState extends State<VolunteerPage> {
  String session = 'Full session · 9:00 AM–12:00 PM';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: plantAppBar(context),
      bottomNavigationBar: PlantNavBar(index: 0),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Heading
          Text('← Greener roots for Erbil', style: TextStyle(color: moss)),
          SizedBox(height: 16),
          Text('A few details.\nA big difference.',
              style: TextStyle(
                  fontSize: 30, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 8),
          Text('Join 28 neighbors for a morning of planting and connection.',
              style: TextStyle(color: grey, fontSize: 15)),
          SizedBox(height: 20),
          whiteCard(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Card title
                Text('Your details',
                    style: TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold, color: forest)),
                SizedBox(height: 20),
                // Input fields
                formField('Full name *', 'Aland Shirzad'),
                formField('Email address *', 'aland.shirzad@example.com'),
                formField('Phone number *', '+964 7XX XXX XXXX'),
                // Availability dropdown
                Text('Availability *', style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 8),
                DropdownButton<String>(
                  value: session,
                  isExpanded: true,
                  items: [
                    'Full session · 9:00 AM–12:00 PM',
                    'First half · 9:00–10:30 AM',
                    'Second half · 10:30 AM–12:00 PM',
                  ].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                  onChanged: (value) {
                    setState(() {
                      session = value!;
                    });
                  },
                ),
                SizedBox(height: 20),
                PlantButton(
                  label: 'Confirm my spot',
                  onPressed: () {
                    Navigator.pop(context);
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
