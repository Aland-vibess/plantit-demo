import 'package:flutter/material.dart';
import '../widgets/plant_widgets.dart';

class CarePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<String> letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    List<String> dates = ['16', '17', '18', '19', '20', '21', '22'];

    return Scaffold(
      backgroundColor: cream,
      appBar: plantAppBar(context),
      bottomNavigationBar: PlantNavBar(index: 2),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Heading and settings button
          Text('Keep good things growing.',
              style: TextStyle(
                  fontSize: 30, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 8),
          Text('A little attention today. A stronger canopy tomorrow.',
              style: TextStyle(color: grey, fontSize: 15)),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: forest,
              minimumSize: Size(double.infinity, 50),
            ),
            child: Text('Reminder settings'),
          ),
          SizedBox(height: 20),
          // Reminder message
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: tint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(Icons.check, color: moss),
                SizedBox(width: 12),
                Expanded(
                  child: Text('Care reminders are on · Email, 1 day before each task.',
                      style: TextStyle(color: forest)),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Text('November 2026',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 16),
          // Week days
          whiteCard(
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (int i = 0; i < 7; i++)
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: i == 1 ? moss : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(letters[i],
                            style: TextStyle(color: i == 1 ? Colors.white : grey)),
                        Text(dates[i],
                            style: TextStyle(
                                fontSize: 18,
                                color: i == 1 ? Colors.white : forest)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: 24),
          // Next task
          Text('Coming up · 3 tasks',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 16),
          whiteCard(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('TODAY · TUE, NOV 17',
                    style: TextStyle(color: clay, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text('Water the young pistachios',
                    style: TextStyle(fontSize: 20, color: forest)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
