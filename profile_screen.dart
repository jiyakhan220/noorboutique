import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import 'detail_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Mock Data Handling (Products List)
  final List<Map<String, String>> products = const [
    {
      'name': 'Designer Kurti',
      'price': 'PKR 3,500',
      'desc': 'Beautiful embroidered summer lawn kurti.',
      'img': '👗',
    },
    {
      'name': 'Bridal Lehenga',
      'price': 'PKR 45,000',
      'desc': 'Premium heavy work wedding lehenga.',
      'img': '👘',
    },
    {
      'name': 'Casual Shalwar Kameez',
      'price': 'PKR 4,000',
      'desc': 'Comfortable daily wear cotton suit.',
      'img': '👚',
    },
    {
      'name': 'Party Wear Frock',
      'price': 'PKR 8,500',
      'desc': 'Elegant chiffon frock for evening parties.',
      'img': '💃',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Noor Boutique Catalog'),
        actions: [
          // Dark Mode Toggle Switch (Bonus Feature)
          IconButton(
            icon: Icon(
              appState.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () => appState.toggleTheme(),
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: ListTile(
              leading: Text(item['img']!, style: const TextStyle(fontSize: 35)),
              title: Text(
                item['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(item['price']!),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(product: item),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
