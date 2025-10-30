import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SelectRoleScreen extends StatefulWidget {
  const SelectRoleScreen({Key? key}) : super(key: key);

  @override
  State<SelectRoleScreen> createState() => _SelectRoleScreenState();
}

class _SelectRoleScreenState extends State<SelectRoleScreen> {
  bool agreeUpdates = false;
  bool agreeTerms = false;

  void _navigateToNext(bool isCitizen) {
    if (!agreeUpdates || !agreeTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please agree to all terms to continue.')),
      );
      return;
    }

    if (isCitizen) {
      // ✅ Fixed: route to citizen create account flow
      context.pushNamed('citizen-create-account');
    } else {
      // ✅ Municipal worker flow remains unchanged
      context.pushNamed('municipal-worker-signup');
    }
  }

  Widget _buildSelectionButton({
    required IconData icon,
    required String title,
    required String description,
    required bool isCitizen,
  }) {
    return InkWell(
      onTap: () => _navigateToNext(isCitizen),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              blurRadius: 6,
              spreadRadius: 2,
              offset: const Offset(0, 3),
              color: Colors.black.withOpacity(0.1),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 40),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckbox({
    required String label,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return Row(
      children: [
        Checkbox(value: value, onChanged: onChanged),
        Expanded(child: Text(label)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Your Role')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(
              'How will you be using MyCommunity?',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Citizen selection
            _buildSelectionButton(
              icon: Icons.person_outline,
              title: 'Citizen',
              description: 'Report issues in your neighbourhood',
              isCitizen: true,
            ),
            const SizedBox(height: 20),

            // Municipal Worker selection
            _buildSelectionButton(
              icon: Icons.engineering_outlined,
              title: 'Municipal Worker',
              description: 'Respond and manage service reports',
              isCitizen: false,
            ),
            const SizedBox(height: 32),

            // Agreement checkboxes
            _buildCheckbox(
              label:
                  'By signing up I agree to receive regular updates from MyCommunity.',
              value: agreeUpdates,
              onChanged: (value) =>
                  setState(() => agreeUpdates = value ?? false),
            ),
            _buildCheckbox(
              label: 'I agree to the MyCommunity Terms and Privacy Policy.',
              value: agreeTerms,
              onChanged: (value) => setState(() => agreeTerms = value ?? false),
            ),
          ],
        ),
      ),
    );
  }
}
