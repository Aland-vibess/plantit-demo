import 'package:flutter/material.dart';
import '../widgets/plant_widgets.dart';

class DonatePage extends StatefulWidget {
  @override
  _DonatePageState createState() => _DonatePageState();
}

class _DonatePageState extends State<DonatePage> {
  String species = 'Persian oak';
  bool dropOff = true;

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
          Text('Give a seedling.\nGrow a future.',
              style: TextStyle(
                  fontSize: 30, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 8),
          Text('Your donation helps 60 native trees find their roots.',
              style: TextStyle(color: grey, fontSize: 15)),
          SizedBox(height: 20),
          whiteCard(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your seedlings',
                    style: TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold, color: forest)),
                SizedBox(height: 20),
                // Species dropdown
                Text('Tree species *', style: TextStyle(fontWeight: FontWeight.w600)),
                DropdownButton<String>(
                  value: species,
                  isExpanded: true,
                  items: ['Persian oak', 'Wild pistachio', 'Olive', 'Pomegranate']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      species = value!;
                    });
                  },
                ),
                SizedBox(height: 16),
                // Quantity field
                Text('Quantity *', style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 8),
                TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: '10',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                SizedBox(height: 20),
                // Delivery choice
                Text('How will they reach us? *',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 10),
                option('I’ll drop them off', dropOff, true),
                SizedBox(height: 10),
                option('Request a pickup', !dropOff, false),
                SizedBox(height: 20),
                PlantButton(
                  label: 'Donate seedlings',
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

  Widget option(String text, bool selected, bool value) {
    return GestureDetector(
      onTap: () {
        setState(() {
          dropOff = value;
        });
      },
      child: Container(
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? tint : cream,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off,
                size: 18, color: moss),
            SizedBox(width: 8),
            Text(text, style: TextStyle(color: forest)),
          ],
        ),
      ),
    );
  }
}
