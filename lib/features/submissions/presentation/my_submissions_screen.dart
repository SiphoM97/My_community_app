import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/presentation/app_theme.dart';
import 'submission_details_screen.dart';

// Mocked full submissions data
final List<Map<String, String>> mockFullSubmissions = [
  {'category': 'Pothole', 'date': '2025-10-25', 'status': 'Pending'},
  {'category': 'Streetlight', 'date': '2025-10-24', 'status': 'Verified'},
  {'category': 'Sewage', 'date': '2025-10-23', 'status': 'Complete'},
  {'category': 'Garbage', 'date': '2025-10-22', 'status': 'Pending'},
  {'category': 'Other', 'date': '2025-10-21', 'status': 'Verified'},
  {'category': 'Pothole', 'date': '2025-10-20', 'status': 'Complete'},
];

class MySubmissionsScreen extends StatelessWidget {
  const MySubmissionsScreen({Key? key}) : super(key: key);

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pending':
        return Colors.orange;
      case 'Verified':
        return Colors.blue;
      case 'Complete':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Submissions')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: mockFullSubmissions.length,
          itemBuilder: (context, index) {
            final report = mockFullSubmissions[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text(report['category']!),
                subtitle: Text(report['date']!),
                trailing: Text(
                  report['status']!,
                  style: TextStyle(
                    color: _getStatusColor(report['status']!),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  // ✅ GoRouter navigation using extra
                  context.goNamed(
                    'submission-details',
                    extra: report, // pass the report data
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
