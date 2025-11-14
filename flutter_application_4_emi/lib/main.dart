import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const EmiApp());
}

class EmiApp extends StatelessWidget {
  const EmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "EMI Calculator",
      home: const EmiCalculator(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class EmiCalculator extends StatefulWidget {
  const EmiCalculator({super.key});

  @override
  State<EmiCalculator> createState() => _EmiCalculatorState();
}

class _EmiCalculatorState extends State<EmiCalculator> {
  final _formKey = GlobalKey<FormState>();

  final _amountController = TextEditingController();
  final _rateController = TextEditingController();
  final _monthsController = TextEditingController();

  String _emiResult = "";
  String _totalInterest = "";

  void _calculateEMI() {
    if (_formKey.currentState!.validate()) {
      double P = double.parse(_amountController.text);
      double annualRate = double.parse(_rateController.text);
      double R = annualRate / 12 / 100;
      int N = int.parse(_monthsController.text);

      double emi = (P * R * pow(1 + R, N)) / (pow(1 + R, N) - 1);
      double totalAmount = emi * N;
      double interest = totalAmount - P;

      setState(() {
        _emiResult = "Monthly EMI: ₹${emi.toStringAsFixed(2)}";
        _totalInterest = "Total Interest: ₹${interest.toStringAsFixed(2)}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("EMI Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Loan Amount",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return "Enter loan amount";
                  if (double.tryParse(value) == null || double.parse(value) <= 0) {
                    return "Enter valid positive number";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _rateController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Annual Interest Rate (%)",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return "Enter interest rate";
                  if (double.tryParse(value) == null || double.parse(value) <= 0) {
                    return "Enter valid number";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _monthsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Loan Tenure (Months)",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return "Enter loan tenure";
                  if (int.tryParse(value) == null || int.parse(value) <= 0) {
                    return "Enter valid positive months";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _calculateEMI,
                child: const Text("Calculate EMI"),
              ),
              const SizedBox(height: 25),
              Text(_emiResult, style: const TextStyle(fontSize: 18)),
              Text(_totalInterest, style: const TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }
}
