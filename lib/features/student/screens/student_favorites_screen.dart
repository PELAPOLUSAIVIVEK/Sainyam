import 'package:flutter/material.dart';

class StudentFavoritesScreen extends StatelessWidget {
  const StudentFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Institutes'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Your Saved Institutes',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          _instituteCard(
            name: 'ABC Institute of Technology',
            course: 'Software Development',
            location: 'Bengaluru',
          ),

          const SizedBox(height: 15),

          _instituteCard(
            name: 'XYZ Training Academy',
            course: 'Java Full Stack',
            location: 'Bengaluru',
          ),
        ],
      ),
    );
  }

  Widget _instituteCard({
    required String name,
    required String course,
    required String location,
  }) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: const CircleAvatar(
          child: Icon(Icons.school),
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          '$course\n$location',
        ),
        isThreeLine: true,
        trailing: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.bookmark),
        ),
      ),
    );
  }
}