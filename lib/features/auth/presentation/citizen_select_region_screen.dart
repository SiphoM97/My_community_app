import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/presentation/app_theme.dart';

class CitizenSelectRegionScreen extends StatefulWidget {
  const CitizenSelectRegionScreen({Key? key}) : super(key: key);

  @override
  State<CitizenSelectRegionScreen> createState() =>
      _CitizenSelectRegionScreenState();
}

class _CitizenSelectRegionScreenState extends State<CitizenSelectRegionScreen> {
  final List<String> _municipalities = [
    'Buffalo City Municipality',
    'Nelson Mandela Bay Municipality',
    'Alfred Nzo',
    'Amathole',
    'Chris Hani',
    'Joe Gqabi',
    'Sarah Baartman',
  ];

  String? _selectedMunicipality;

  void _continue() {
    if (_selectedMunicipality == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your municipality')),
      );
      return;
    }

    // ✅ Navigate to HomeScreen using GoRouter named route
    context.goNamed('home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Your Region')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 32),
            Text(
              'Choose your municipality',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
                child: DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Municipality',
                    border: InputBorder.none,
                  ),
                  value: _selectedMunicipality,
                  items: _municipalities
                      .map(
                        (muni) =>
                            DropdownMenuItem(value: muni, child: Text(muni)),
                      )
                      .toList(),
                  onChanged: (val) =>
                      setState(() => _selectedMunicipality = val),
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _continue,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                child: const Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
