import 'package:flutter/material.dart';

// Simple model inside same file (easy for assignment)
class Employee {
  final String empId;
  final String name;
  final String gender;
  final String dept;
  final String username;
  final String password;

  Employee({
    required this.empId,
    required this.name,
    required this.gender,
    required this.dept,
    required this.username,
    required this.password,
  });
}

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({super.key});

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen> {
  final _formKey = GlobalKey<FormState>();

  final _empIdController = TextEditingController();
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  String _gender = "Male";
  String _dept = "IT";

  final List<Employee> _employees = [];

  void _addEmployee() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _employees.add(
          Employee(
            empId: _empIdController.text,
            name: _nameController.text,
            gender: _gender,
            dept: _dept,
            username: _usernameController.text,
            password: _passwordController.text,
          ),
        );
      });

      // Clear fields
      _empIdController.clear();
      _nameController.clear();
      _usernameController.clear();
      _passwordController.clear();
    }
  }

  @override
  void dispose() {
    _empIdController.dispose();
    _nameController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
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
        title: const Text("Employee List"),
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // FORM
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _empIdController,
                    decoration: fieldDecoration.copyWith(labelText: "Emp ID"),
                    validator: (value) => value!.isEmpty ? "Enter ID" : null,
                  ),

                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _nameController,
                    decoration: fieldDecoration.copyWith(
                      labelText: "Full Name",
                    ),
                    validator: (value) => value!.isEmpty ? "Enter name" : null,
                  ),

                  const SizedBox(height: 12),
                  DropdownButtonFormField(
                    value: _gender,
                    items: ["Male", "Female"]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (val) {
                      setState(() {
                        _gender = val!;
                      });
                    },
                    decoration: fieldDecoration.copyWith(labelText: "Gender"),
                  ),

                  const SizedBox(height: 12),
                  DropdownButtonFormField(
                    value: _dept,
                    items: ["IT", "HR", "Finance"]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (val) {
                      setState(() {
                        _dept = val!;
                      });
                    },
                    decoration: fieldDecoration.copyWith(
                      labelText: "Department",
                    ),
                  ),

                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _usernameController,
                    decoration: fieldDecoration.copyWith(labelText: "Username"),
                    validator: (value) =>
                        value!.isEmpty ? "Enter username" : null,
                  ),

                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _passwordController,
                    decoration: fieldDecoration.copyWith(labelText: "Password"),
                    obscureText: true,
                    validator: (value) =>
                        value!.isEmpty ? "Enter password" : null,
                  ),

                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: buttonStyle,
                      onPressed: _addEmployee,
                      child: const Text("Add Employee"),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // LISTVIEW
            _employees.isNotEmpty
                ? ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _employees.length,
                    itemBuilder: (context, index) {
                      final e = _employees[index];

                      return Card(
                        color: Colors.orange.shade100,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.orange.shade700,
                            foregroundColor: Colors.white,
                            child: Text(e.name[0]),
                          ),
                          title: Text(e.name),
                          subtitle: Text(
                            "ID: ${e.empId}\n"
                            "Gender: ${e.gender}\n"
                            "Dept: ${e.dept}\n"
                            "Username: ${e.username}\n"
                            "Password: ${e.password}",
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                _employees.removeAt(index);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  )
                : const Text("No Data"),
          ],
        ),
      ),
    );
  }
}
