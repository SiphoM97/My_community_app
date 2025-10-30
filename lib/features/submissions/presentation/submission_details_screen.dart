import 'package:flutter/material.dart';
import '../../core/presentation/app_theme.dart';

class SubmissionDetailsScreen extends StatelessWidget {
  final Map<String, String> report;

  const SubmissionDetailsScreen({Key? key, required this.report}) : super(key: key);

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
    // Ensure all fields have fallback values
    final category = report['category'] ?? 'Unknown';
    final date = report['date'] ?? 'Unknown';
    final status = report['status'] ?? 'Unknown';
    final description = report['description'] ?? 'No description available';
    final gpsLocation = report['gps'] ?? 'Latitude: -26.2041, Longitude: 28.0473';

    return Scaffold(
      appBar: AppBar(title: const Text('Submission Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildCard('Category', category),
            _buildCard('Date Submitted', date),
            _buildCard('Status', status, statusColor: _getStatusColor(status)),
            _buildCard('Description', description),
            _buildCard('GPS Location', gpsLocation),
          ],
        ),
      ),
    );
  }

  // Helper method to reduce repetition
  Widget _buildCard(String title, String subtitle, {Color? statusColor}) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(title),
        subtitle: Text(
          subtitle,
          style: statusColor != null
              ? TextStyle(color: statusColor, fontWeight: FontWeight.bold)
              : null,
        ),
      ),
    );
  }
}
