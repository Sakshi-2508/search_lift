import 'package:flutter/material.dart';
import 'package:search_lift/search_lift.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Search Lift Example',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const SearchExamplePage(),
    );
  }
}

class SearchExamplePage extends StatelessWidget {
  const SearchExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    final users = [
      'Sakshi Angre',
      'John Doe',
      'Sarah Smith',
      'Alex Johnson',
      'Michael Brown',
      'Emma Wilson',
      'David Miller',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Lift Example'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SearchLift<String>(
          items: users,
          animatedHints: const [
            'Search users...',
            'Search products...',
            'Search orders...',
          ],
          searchableFields: [
            (user) => user,
          ],
          itemBuilder: (context, user, query) {
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(user[0]),
                ),
                title: HighlightedText(
                  text: user,
                  query: query,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
