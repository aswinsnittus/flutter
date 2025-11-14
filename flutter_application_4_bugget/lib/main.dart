import 'package:flutter/material.dart';

void main() {
  runApp(const BudgetApp());
}

class BudgetApp extends StatelessWidget {
  const BudgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Budget Calculator",
      home: const BudgetCalculator(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BudgetCalculator extends StatefulWidget {
  const BudgetCalculator({super.key});

  @override
  State<BudgetCalculator> createState() => _BudgetCalculatorState();
}

class _BudgetCalculatorState extends State<BudgetCalculator> {
  final _formKey = GlobalKey<FormState>();

  final _incomeController = TextEditingController();
  final _rentController = TextEditingController();
  final _foodController = TextEditingController();
  final _transportController = TextEditingController();
  final _otherController = TextEditingController();

  String _balanceText = "";
  Color _balanceColor = Colors.black;

  void _calculateBalance() {
    if (_formKey.currentState!.validate()) {
      double income = double.parse(_incomeController.text);
      double rent = double.parse(_rentController.text);
      double food = double.parse(_foodController.text);
      double transport = double.parse(_transportController.text);
      double others = double.parse(_otherController.text);

      double balance = income - (rent + food + transport + others);

      setState(() {
        if (balance < 0) {
          _balanceColor = Colors.red;
          _balanceText = "Balance: ₹$balance  — You are overspending!";
        } else {
          _balanceColor = Colors.green;
          _balanceText = "Balance: ₹$balance  — Good job!";
        }
      });
    }
  }

  InputDecoration _input(String label) {
    return InputDecoration(labelText: label, border: const OutlineInputBorder());
  }

  String? _validate(String? value) {
    if (value == null || value.isEmpty) return "Required";
    if (double.tryParse(value) == null) return "Enter valid number";
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Budget Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: _incomeController, validator: _validate, decoration: _input("Monthly Income")),
              const SizedBox(height: 15),
              TextFormField(controller: _rentController, validator: _validate, decoration: _input("Rent / EMI")),
              const SizedBox(height: 15),
              TextFormField(controller: _foodController, validator: _validate, decoration: _input("Food Expenses")),
              const SizedBox(height: 15),
              TextFormField(controller: _transportController, validator: _validate, decoration: _input("Transport Expenses")),
              const SizedBox(height: 15),
              TextFormField(controller: _otherController, validator: _validate, decoration: _input("Other Expenses")),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _calculateBalance,
                child: const Text("Calculate Balance"),
              ),
              const SizedBox(height: 20),
              Text(
                _balanceText,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _balanceColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
