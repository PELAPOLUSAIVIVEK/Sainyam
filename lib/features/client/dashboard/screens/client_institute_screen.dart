import 'package:flutter/material.dart';

class ClientInstituteScreen extends StatefulWidget {
  const ClientInstituteScreen({super.key});

  @override
  State<ClientInstituteScreen> createState() =>
      _ClientInstituteScreenState();
}

class _ClientInstituteScreenState extends State<ClientInstituteScreen> {
  final List<Map<String, String>> _courses = [
    {
      'name': 'Computer Science',
      'duration': '4 years',
      'fees': '₹80,000 per year',
    },
    {
      'name': 'Information Technology',
      'duration': '4 years',
      'fees': '₹75,000 per year',
    },
    {
      'name': 'Electronics and Communication',
      'duration': '4 years',
      'fees': '₹70,000 per year',
    },
  ];

  Future<void> _showAddCourseDialog() async {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final durationController = TextEditingController();
    final feesController = TextEditingController();

    final newCourse = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Course'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Course name',
                      hintText: 'Example: Computer Science',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter the course name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: durationController,
                    decoration: const InputDecoration(
                      labelText: 'Duration',
                      hintText: 'Example: 4 years',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter the duration';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: feesController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Fees',
                      hintText: 'Example: ₹80,000 per year',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter the fees';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(
                    dialogContext,
                    {
                      'name': nameController.text.trim(),
                      'duration': durationController.text.trim(),
                      'fees': feesController.text.trim(),
                    },
                  );
                }
              },
              child: const Text('Add Course'),
            ),
          ],
        );
      },
    );

    nameController.dispose();
    durationController.dispose();
    feesController.dispose();

    if (!mounted || newCourse == null) return;

    setState(() {
      _courses.add(newCourse);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Course added successfully')),
    );
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature will be implemented later.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Institute'),
        actions: [
          IconButton(
            onPressed: () => _showComingSoon('Notifications'),
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'ABC Institute of Technology',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Bengaluru, Karnataka',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),

          const Text(
            'Overview',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.6,
            children: [
              _OverviewCard(
                title: 'Courses',
                value: _courses.length.toString(),
                icon: Icons.menu_book_outlined,
              ),
              const _OverviewCard(
                title: 'Enquiries',
                value: '12',
                icon: Icons.mail_outline,
              ),
              const _OverviewCard(
                title: 'Students',
                value: '85',
                icon: Icons.people_outline,
              ),
              const _OverviewCard(
                title: 'Profile Views',
                value: '240',
                icon: Icons.visibility_outlined,
              ),
            ],
          ),

          const SizedBox(height: 28),

          Row(
            children: [
              const Expanded(
                child: Text(
                  'Courses',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: _showAddCourseDialog,
                icon: const Icon(Icons.add),
                label: const Text('Add Course'),
              ),
            ],
          ),
          const SizedBox(height: 8),

          if (_courses.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No courses added yet.'),
              ),
            )
          else
            ..._courses.map(
              (course) => Card(
                child: ListTile(
                  leading: const Icon(Icons.menu_book_outlined),
                  title: Text(
                    course['name']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${course['duration']} • ${course['fees']}',
                  ),
                ),
              ),
            ),

          const SizedBox(height: 28),

          const Text(
            'Quick Actions',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          _QuickAction(
            icon: Icons.add_circle_outline,
            title: 'Add Course',
            subtitle: 'Create a new course listing',
            onTap: _showAddCourseDialog,
          ),
          _QuickAction(
            icon: Icons.edit_outlined,
            title: 'Edit Institute Details',
            subtitle: 'Update your institute information',
            onTap: () => _showComingSoon('Edit Institute'),
          ),
          _QuickAction(
            icon: Icons.visibility_outlined,
            title: 'View Public Profile',
            subtitle: 'See how students view your institute',
            onTap: () => _showComingSoon('Public Profile'),
          ),
        ],
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _OverviewCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, size: 26),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}