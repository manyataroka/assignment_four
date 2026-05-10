import 'package:flutter/material.dart';

class EmployeeView extends StatefulWidget {
  const EmployeeView({super.key});

  @override
  State<EmployeeView> createState() => _EmployeeViewState();
}

class _EmployeeViewState extends State<EmployeeView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _positionController = TextEditingController();
  final TextEditingController _salaryController = TextEditingController();
  String _employeeInfo = '';

  @override
  void dispose() {
    _nameController.dispose();
    _positionController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  void _saveEmployee() {
    setState(() {
      final name = _nameController.text.trim();
      final position = _positionController.text.trim();
      final salary = _salaryController.text.trim();

      if (name.isEmpty || position.isEmpty || salary.isEmpty) {
        _employeeInfo = 'Please fill all fields.';
      } else {
        _employeeInfo =
            'Saved employee: $name\nPosition: $position\nSalary: $salary';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: Colors.orange.shade700,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(vertical: 16),
    );

    final fieldDecoration = InputDecoration(
      filled: true,
      fillColor: Colors.orange.shade50,
      labelStyle: const TextStyle(color: Colors.orange),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.orange.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.orange.shade700),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: const Text('Employee Screen'),
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: fieldDecoration.copyWith(labelText: 'Employee Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _positionController,
              decoration: fieldDecoration.copyWith(labelText: 'Position'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _salaryController,
              keyboardType: TextInputType.number,
              decoration: fieldDecoration.copyWith(labelText: 'Salary'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: buttonStyle,
              onPressed: _saveEmployee,
              child: const Text('Save'),
            ),
            const SizedBox(height: 20),
            Text(_employeeInfo, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
