import 'package:flutter/material.dart';

// PlantIt - complete app in one file (Aland Shirzad)
// Images needed: assets/community.png and assets/oak.png (see pubspec.yaml)

// ================= main.dart =================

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

// ================= widgets/plant_widgets.dart =================

// PlantIt brand colors (from the Figma design)
const Color forest = Color(0xFF1E4D36);
const Color moss = Color(0xFF2C6A4A);
const Color cream = Color(0xFFF7F5EC);
const Color tint = Color(0xFFE5ECDD);
const Color clay = Color(0xFFC0501F);
const Color grey = Color(0xFF6B7368);

// Top bar used on every page: logo, notifications and menu
AppBar plantAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    automaticallyImplyLeading: false,
    title: Row(
      children: [
        Icon(Icons.eco_outlined, color: moss),
        SizedBox(width: 10),
        Text('PlantIt',
            style: TextStyle(color: forest, fontWeight: FontWeight.bold)),
      ],
    ),
    actions: [
      IconButton(
        icon: Icon(Icons.notifications_none, color: forest),
        onPressed: () {},
      ),
      IconButton(
        icon: Icon(Icons.menu, color: forest),
        onPressed: () {
          Navigator.pushNamed(context, '/signup');
        },
      ),
    ],
  );
}

// Reusable orange button (like ModernButton from the lectures)
class PlantButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const PlantButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: clay,
        foregroundColor: Colors.white,
        minimumSize: Size(double.infinity, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Text(label,
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
    );
  }
}

// Bottom tabs: Explore, My trees, Care, Impact
class PlantNavBar extends StatelessWidget {
  final int index;

  const PlantNavBar({required this.index});

  @override
  Widget build(BuildContext context) {
    List<String> routes = ['/', '/tree', '/care', '/impact'];
    return BottomNavigationBar(
      currentIndex: index,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: forest,
      unselectedItemColor: forest,
      onTap: (i) {
        Navigator.pushReplacementNamed(context, routes[i]);
      },
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
        BottomNavigationBarItem(icon: Icon(Icons.park_outlined), label: 'My trees'),
        BottomNavigationBarItem(icon: Icon(Icons.water_drop_outlined), label: 'Care'),
        BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Impact'),
      ],
    );
  }
}

// White rounded card used for forms and stats
Widget whiteCard(Widget child) {
  return Container(
    padding: EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
    ),
    child: child,
  );
}

// Label + input box used in every form
Widget formField(String label, String hint, {bool hidden = false}) {
  return Padding(
    padding: EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.w600)),
        SizedBox(height: 8),
        TextField(
          obscureText: hidden,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    ),
  );
}

// ================= pages/signup_page.dart =================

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

// ================= pages/explore_page.dart =================

class ExplorePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: plantAppBar(context),
      bottomNavigationBar: PlantNavBar(index: 0),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Hero card
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: forest,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('TOGETHER, WE GROW',
                    style: TextStyle(color: tint, fontSize: 12)),
                SizedBox(height: 12),
                Text('Put down roots.\nLift up a community.',
                    style: TextStyle(color: Colors.white, fontSize: 26)),
                SizedBox(height: 12),
                Text(
                  'Support tree-planting initiatives across Erbil and the Kurdistan Region.',
                  style: TextStyle(color: tint, fontSize: 15),
                ),
                SizedBox(height: 16),
                PlantButton(
                  label: 'Find your next planting  →',
                  onPressed: () {
                    Navigator.pushNamed(context, '/campaign');
                  },
                ),
                SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset('assets/community.png',
                      height: 120, width: double.infinity, fit: BoxFit.cover),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          // Community numbers
          Row(
            children: [
              Expanded(child: stat('12,480', 'trees planted')),
              Expanded(child: stat('38', 'active campaigns')),
              Expanded(child: stat('94%', 'survival rate')),
            ],
          ),
          SizedBox(height: 24),
          Text('Find your patch of green',
              style: TextStyle(
                  fontSize: 28, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 8),
          Text('Real people. Local roots. Lasting change.',
              style: TextStyle(color: grey, fontSize: 15)),
          SizedBox(height: 20),
          // Search box
          TextField(
            decoration: InputDecoration(
              labelText: 'Search campaigns',
              hintText: 'Search by campaign or neighborhood',
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget stat(String number, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(number,
            style: TextStyle(
                fontSize: 26, color: moss, fontWeight: FontWeight.w600)),
        Text(label, style: TextStyle(fontSize: 12, color: grey)),
      ],
    );
  }
}

// ================= pages/campaign_page.dart =================

class CampaignPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: plantAppBar(context),
      bottomNavigationBar: PlantNavBar(index: 0),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Back link
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back, size: 18, color: grey),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              Text('All campaigns / Erbil, Kurdistan Region',
                  style: TextStyle(color: grey)),
            ],
          ),
          // Campaign photo
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset('assets/community.png',
                height: 230, width: double.infinity, fit: BoxFit.cover),
          ),
          SizedBox(height: 20),
          // Campaign information
          Row(
            children: [
              Icon(Icons.circle, size: 10, color: moss),
              SizedBox(width: 8),
              Text('REGISTRATION OPEN',
                  style: TextStyle(color: moss, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 16),
          Text('Greener roots\nfor Erbil',
              style: TextStyle(
                  fontSize: 32, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 16),
          Text(
            'Help us give 60 native trees a new home. Spend a morning outdoors with neighbors.',
            style: TextStyle(fontSize: 16, color: grey, height: 1.4),
          ),
          SizedBox(height: 16),
          Text('Hosted by Green Erbil Community',
              style: TextStyle(color: moss, fontWeight: FontWeight.bold)),
          SizedBox(height: 24),
          // Date card with actions
          whiteCard(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Saturday, November 21',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('9:00 AM–12:00 PM · Erbil local time',
                    style: TextStyle(color: grey)),
                SizedBox(height: 16),
                PlantButton(
                  label: 'Volunteer',
                  onPressed: () {
                    Navigator.pushNamed(context, '/volunteer');
                  },
                ),
                SizedBox(height: 10),
                PlantButton(
                  label: 'Donate seedlings',
                  onPressed: () {
                    Navigator.pushNamed(context, '/donate');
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

// ================= pages/volunteer_page.dart =================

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

// ================= pages/donate_page.dart =================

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

// ================= pages/tree_page.dart =================

class TreePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: plantAppBar(context),
      bottomNavigationBar: PlantNavBar(index: 1),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Text('← My trees / GC-0184', style: TextStyle(color: moss)),
          SizedBox(height: 16),
          // Tree name
          Text('A Kurdish oak. A growing legacy.',
              style: TextStyle(
                  fontSize: 30, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 8),
          Text('Persian oak · Quercus brantii · Tree GC-0184',
              style: TextStyle(color: grey)),
          SizedBox(height: 20),
          // Update button
          PlantButton(
            label: 'Add growth update',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Growth update saved')),
              );
            },
          ),
          SizedBox(height: 20),
          // Tree photo
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset('assets/oak.png',
                height: 280, width: double.infinity, fit: BoxFit.cover),
          ),
          SizedBox(height: 30),
          // Status card
          whiteCard(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.circle, size: 10, color: moss),
                    SizedBox(width: 8),
                    Text('HEALTHY & GROWING',
                        style: TextStyle(color: moss, fontWeight: FontWeight.bold)),
                  ],
                ),
                SizedBox(height: 16),
                Text('1.2 m', style: TextStyle(fontSize: 44, color: moss)),
                Text('Current height · +40 cm since planting',
                    style: TextStyle(color: grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================= pages/care_page.dart =================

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

// ================= pages/impact_page.dart =================

class ImpactPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: plantAppBar(context),
      bottomNavigationBar: PlantNavBar(index: 3),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Heading
          Text('Look what we’re growing.',
              style: TextStyle(
                  fontSize: 30, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 8),
          Text('Every tree is a small act of hope. Together, they add up.',
              style: TextStyle(color: grey, fontSize: 15)),
          SizedBox(height: 20),
          // Report and filter buttons
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: forest,
              minimumSize: Size(double.infinity, 50),
            ),
            child: Text('Download report ↓'),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: filterButton('Erbil')),
              SizedBox(width: 12),
              Expanded(child: filterButton('All time')),
            ],
          ),
          SizedBox(height: 20),
          // Statistics list
          statCard('12,480', 'Trees planted', 'Across Erbil'),
          statCard('38', 'Active campaigns', 'Growing together'),
          statCard('3,260', 'Volunteers', 'Giving their time'),
          statCard('19,840', 'Seedlings donated', 'Generosity in action'),
        ],
      ),
    );
  }

  Widget filterButton(String text) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: forest,
        minimumSize: Size(0, 50),
      ),
      child: Text('$text ⌄'),
    );
  }

  Widget statCard(String number, String title, String subtitle) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: whiteCard(
        Row(
          children: [
            SizedBox(
              width: 120,
              child: Text(number, style: TextStyle(fontSize: 30, color: moss)),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle, style: TextStyle(color: grey, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
