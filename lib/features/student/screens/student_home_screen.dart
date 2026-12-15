import 'package:flutter/material.dart';

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SAINYAM',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_outlined,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Welcome section
            const Text(
              'Welcome, Student! 👋',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Find the right institute for your learning journey.',
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            // Search box
            TextField(
              decoration: InputDecoration(
                hintText: 'Search institutes...',
                prefixIcon: const Icon(
                  Icons.search,
                ),
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.tune,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Categories
            const Text(
              'Explore Categories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [

                  _categoryCard(
                    icon: Icons.computer,
                    title: 'IT & Software',
                  ),

                  _categoryCard(
                    icon: Icons.business_center,
                    title: 'Business',
                  ),

                  _categoryCard(
                    icon: Icons.engineering,
                    title: 'Engineering',
                  ),

                  _categoryCard(
                    icon: Icons.language,
                    title: 'Languages',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Popular institutes
            const Text(
              'Popular Institutes',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            _instituteCard(
              name: 'ABC Institute of Technology',
              location: 'Bengaluru',
              course: 'Software Development',
            ),

            const SizedBox(height: 15),

            _instituteCard(
              name: 'XYZ Training Academy',
              location: 'Bengaluru',
              course: 'Java Full Stack',
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Category card
  Widget _categoryCard({
    required IconData icon,
    required String title,
  }) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(
        right: 12,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(
            icon,
            size: 30,
          ),

          const SizedBox(height: 8),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Institute card
  Widget _instituteCard({
    required String name,
    required String location,
    required String course,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [

            const CircleAvatar(
              radius: 28,
              child: Icon(
                Icons.school,
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    course,
                    style: const TextStyle(
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [

                      const Icon(
                        Icons.location_on_outlined,
                        size: 16,
                      ),

                      const SizedBox(width: 4),

                      Text(location),
                    ],
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.bookmark_border,
              ),
            ),
          ],
        ),
      ),
    );
  }
}