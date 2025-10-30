import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:go_router/go_router.dart';
import '../../core/presentation/app_theme.dart';

// Screens
import '../../submissions/presentation/my_submissions_screen.dart';
import '../../submissions/presentation/submission_details_screen.dart';
import 'report_issue_screen.dart';

// Mocked reports for preview
final List<Map<String, String>> mockReports = [
  {'category': 'Pothole', 'date': '2025-10-25', 'status': 'Pending'},
  {'category': 'Streetlight', 'date': '2025-10-24', 'status': 'Verified'},
  {'category': 'Sewage', 'date': '2025-10-23', 'status': 'Complete'},
  {'category': 'Other', 'date': '2025-10-22', 'status': 'Pending'},
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  Widget _buildReportPreview(BuildContext context) {
    final preview = mockReports.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'My Submissions',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () => context.pushNamed('my-submissions'),
              child: const Text('See All'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...preview.map(
          (report) => Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              title: Text(report['category'] ?? 'Unknown'),
              subtitle: Text(report['date'] ?? 'Unknown'),
              trailing: Text(
                report['status'] ?? 'Unknown',
                style: TextStyle(
                  color: report['status'] == 'Pending'
                      ? Colors.orange
                      : report['status'] == 'Verified'
                      ? Colors.blue
                      : Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                // GoRouter navigation with extra
                context.pushNamed('submission-details', extra: report);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMap() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 250,
        child: FlutterMap(
          options: MapOptions(center: LatLng(-32.9707, 26.8722), zoom: 7.5),
          children: [
            TileLayer(
              urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
              userAgentPackageName: 'com.example.mycommunityapp',
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildReportPreview(context),
            const SizedBox(height: 16),
            Expanded(child: Center(child: _buildMap())),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => context.pushNamed('report-issue'),
              icon: const Icon(Icons.report_problem_outlined),
              label: const Text('Report an Issue'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
