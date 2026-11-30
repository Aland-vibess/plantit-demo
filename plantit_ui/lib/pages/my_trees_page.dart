import 'package:flutter/material.dart';

class MyTreesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Trees'),
        backgroundColor: Color(0xFF1E4D36),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20.0),
            child: Image.asset('assets/oak.png',
                height: 220, fit: BoxFit.cover),
          ),
          SizedBox(height: 16),
          treeTile('Persian oak', 'Tree GC-0184 · 1.2 m', 'Healthy'),
          treeTile('Wild pistachio', 'Tree MO-0912 · 0.7 m', 'Needs water'),
          treeTile('Sissoo', 'Tree CR-0031 · 1.8 m', 'Healthy'),
        ],
      ),
    );
  }

  Widget treeTile(String name, String info, String status) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: AssetImage('assets/oak.png'),
        ),
        title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(info),
        trailing: Text(
          status,
          style: TextStyle(
            color: status == 'Healthy' ? Colors.green : Colors.orange,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
