import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DigitalIDCard(),
    );
  }
}

class DigitalIDCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEDE7F6), // Light lavender
      appBar: AppBar(
        title: const Text(
          'Digital ID Card',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF673AB7), // Deep purple
      ),
      body: Center(
        child: Container(
          width: 330,
          decoration: BoxDecoration(
            color: Color(0xFFFDFDFD), // Slightly off-white
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              const CircleAvatar(
                radius: 45,
                backgroundImage: NetworkImage(
                  'https://cdn-icons-png.flaticon.com/512/4140/4140048.png',
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Swarna Paul',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Batch: 61, Department of CSE',
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 15),
              const Divider(thickness: 1),
              const ListTile(
                leading: Icon(Icons.perm_identity),
                title: Text('ID: 0182310012101058'),
              ),
              const ListTile(
                leading: Icon(Icons.email),
                title: Text('Email: swarnapaul.cse@gmail.com'),
              ),
              const ListTile(
                leading: Icon(Icons.phone),
                title: Text('Phone: 017957647876'),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
