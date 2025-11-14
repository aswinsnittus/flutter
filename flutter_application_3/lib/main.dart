import 'package:flutter/material.dart';

void main() {
  runApp(const Exercise3App());
}

class Exercise3App extends StatelessWidget {
  const Exercise3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercise 3 - Dynamic ListView',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const EmployeeListScreen(),
    );
  }
}

class Employee {
  final String name;
  final int id;
  final String department;

  Employee({
    required this.name,
    required this.id,
    required this.department,
  });
}

class EmployeeListScreen extends StatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  State<EmployeeListScreen> createState() => _EmployeeListScreenState();
}

class _EmployeeListScreenState extends State<EmployeeListScreen> {
  final List<Employee> _employees = [
    Employee(name: "John David", id: 1001, department: "HR"),
    Employee(name: "Alice Johnson", id: 1237, department: "Finance Officer"),
    Employee(name: "Michael Brown", id: 1457, department: "Engineer"),
    Employee(name: "Robert Wilson", id: 2571, department: "Manager"),
  ];

  int _nextId = 3000;

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void _showEmployeeDialog(Employee emp) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Selected Employee'),
        content: Text(
          'Name: ${emp.name}\nID: ${emp.id}\nDepartment: ${emp.department}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _addEmployee() {
    setState(() {
      _employees.add(
        Employee(
          name: "New Employee $_nextId",
          id: _nextId,
          department: "New Dept",
        ),
      );
      _nextId++;
    });
    _showSnackBar('Added a new employee');
  }

  void _removeEmployeeAt(int index) {
    final removed = _employees[index];
    setState(() => _employees.removeAt(index));
    _showSnackBar('Removed ${removed.name}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 3 — Dynamic ListView'),
      ),
      body: _employees.isEmpty
          ? const Center(child: Text('No employees. Tap + to add one.'))
          : ListView.builder(
              itemCount: _employees.length,
              itemBuilder: (context, index) {
                final emp = _employees[index];
                return Column(
                  children: [
                    // Wrap with InkWell to detect gestures with ripple effect
                    InkWell(
                      onTap: () {
                        // Single tap: show SnackBar
                        _showSnackBar('Tapped on ${emp.name} (ID: ${emp.id})');
                      },
                      onDoubleTap: () {
                        // Double tap: show dialog with details
                        _showEmployeeDialog(emp);
                      },
                      onLongPress: () {
                        // Long press: show options bottom sheet
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => SafeArea(
                            child: Wrap(
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.info),
                                  title: const Text('View Details'),
                                  onTap: () {
                                    Navigator.pop(context);
                                    _showEmployeeDialog(emp);
                                  },
                                ),
                                ListTile(
                                  leading: const Icon(Icons.delete),
                                  title: const Text('Delete'),
                                  onTap: () {
                                    Navigator.pop(context);
                                    _removeEmployeeAt(index);
                                  },
                                ),
                                ListTile(
                                  leading: const Icon(Icons.cancel),
                                  title: const Text('Cancel'),
                                  onTap: () => Navigator.pop(context),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      child: ListTile(
                        leading: CircleAvatar(child: Text(emp.name[0])),
                        title: Text(emp.name),
                        subtitle: Text('ID: ${emp.id}'),
                        trailing: Text(emp.department),
                      ),
                    ),
                    const Divider(height: 0),
                  ],
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addEmployee,
        tooltip: 'Add Employee',
        child: const Icon(Icons.add),
      ),
    );
  }
}
