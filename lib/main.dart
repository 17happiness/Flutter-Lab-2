import 'package:flutter/material.dart';

void main() {
  runApp(const FarmerApp());
}

class FarmerApp extends StatelessWidget {
  const FarmerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Farmer Dashboard',
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  final List<Map<String, dynamic>> features = const [
    {
      'title': 'My Farm',
      'description': 'View your farm information',
      'icon': Icons.agriculture,
    },
    {
      'title': 'Farm Records',
      'description': 'Manage your farming records',
      'icon': Icons.description,
    },
    {
      'title': 'Profile',
      'description': 'View your personal information',
      'icon': Icons.person,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmer Dashboard'),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Welcome, Farmer!',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Manage your farm activities in one place.',
            style: TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 20),

          const Text(
            'Available Features',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          ...features.map((feature) {
            return Card(
              child: ListTile(
                leading: Icon(
                  feature['icon'],
                  color: Colors.green,
                ),
                title: Text(feature['title']),
                subtitle: Text(feature['description']),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                ),
              ),
            );
          }),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}