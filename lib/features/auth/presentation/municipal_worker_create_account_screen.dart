import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MunicipalWorkerCreateAccountScreen extends StatefulWidget {
  const MunicipalWorkerCreateAccountScreen({Key? key}) : super(key: key);

  @override
  State<MunicipalWorkerCreateAccountScreen> createState() =>
      _MunicipalWorkerCreateAccountScreenState();
}

class _MunicipalWorkerCreateAccountScreenState
    extends State<MunicipalWorkerCreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _surnameController = TextEditingController();
  final TextEditingController _districtController = TextEditingController();
  final TextEditingController _employeeIdController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // Navigate using GoRouter to the verification screen
      context.goNamed('municipal-worker-verification');
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    _districtController.dispose();
    _employeeIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Municipal Worker Account')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    children: [
                      _buildTextField(_nameController, 'First Name'),
                      _buildTextField(_surnameController, 'Surname'),
                      _buildTextField(
                        _districtController,
                        'Municipal District',
                      ),
                      _buildTextField(_employeeIdController, 'Employee ID'),
                      _buildTextField(
                        _passwordController,
                        'Password',
                        obscureText: true,
                      ),
                    ],
                  ),
                ),
              ),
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
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    bool obscureText = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
        validator: (val) =>
            val == null || val.isEmpty ? '$label is required' : null,
      ),
    );
  }
}
