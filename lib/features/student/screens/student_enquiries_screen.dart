import 'package:flutter/material.dart';

class StudentEnquiriesScreen extends StatelessWidget {
  const StudentEnquiriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Enquiries'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Your Enquiries',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          _enquiryCard(
            institute: 'ABC Institute of Technology',
            course: 'Software Development',
            status: 'Pending',
          ),

          const SizedBox(height: 15),

          _enquiryCard(
            institute: 'XYZ Training Academy',
            course: 'Java Full Stack',
            status: 'Responded',
          ),
        ],
      ),
    );
  }

  Widget _enquiryCard({
    required String institute,
    required String course,
    required String status,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  child: Icon(Icons.school),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    institute,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Text('Course: $course'),

            const SizedBox(height: 8),

            Row(
              children: [
                const Text(
                  'Status: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(status),
              ],
            ),
          ],
        ),
      ),
    );
  }
}