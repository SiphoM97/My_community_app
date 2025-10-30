import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/presentation/app_theme.dart';

class MunicipalWorkerSignupScreen extends StatefulWidget {
  const MunicipalWorkerSignupScreen({Key? key}) : super(key: key);

  @override
  State<MunicipalWorkerSignupScreen> createState() =>
      _MunicipalWorkerSignupScreenState();
}

class _MunicipalWorkerSignupScreenState
    extends State<MunicipalWorkerSignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _surnameController = TextEditingController();
  final TextEditingController _employeeIdController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String? _selectedMunicipality;

  final List<String> _municipalities = [
    'Buffalo City Municipality',
    'Nelson Mandela Bay Municipality',
    'Alfred Nzo',
    'Amathole',
    'Chris Hani',
    'Joe Gqabi',
    'Sarah Baartman',
  ];

  void _submit() {
    if (_formKey.currentState!.validate() && _selectedMunicipality != null) {
      // ✅ Navigate using GoRouter named route
      context.goNamed('municipal-worker-verification');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    _employeeIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Municipal Account')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                const SizedBox(height: 12),
                Text(
                  'Enter your details to create an account',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),

                // Name Field
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'First Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 16),

                // Surname Field
                TextFormField(
                  controller: _surnameController,
                  decoration: const InputDecoration(
                    labelText: 'Surname',
                    border: OutlineInputBorder(),
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 16),

                // Municipality Dropdown
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Select Municipality',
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
                  validator: (val) =>
                      val == null ? 'Please select a municipality' : null,
                ),
                const SizedBox(height: 16),

                // Employee ID
                TextFormField(
                  controller: _employeeIdController,
                  decoration: const InputDecoration(
                    labelText: 'Employee ID',
                    border: OutlineInputBorder(),
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 16),

                // Password
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Create Password',
                    border: OutlineInputBorder(),
                  ),
                  validator: (val) => val == null || val.length < 6
                      ? 'Minimum 6 characters'
                      : null,
                ),
                const SizedBox(height: 32),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    child: const Text('Create Account'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
