import 'package:flutter/material.dart';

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
