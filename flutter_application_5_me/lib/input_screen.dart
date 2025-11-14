import 'package:flutter/material.dart';
import 'budget_model.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();

  final income = TextEditingController();
  final rent = TextEditingController();
  final food = TextEditingController();
  final transport = TextEditingController();
  final others = TextEditingController();

  InputDecoration box(String label) => InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      );

  String? validate(String? v) {
    if (v == null || v.isEmpty) return "Required";
    if (double.tryParse(v) == null) return "Enter valid number";
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Budget Form")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: income, validator: validate, decoration: box("Monthly Income")),
              const SizedBox(height: 15),
              TextFormField(controller: rent, validator: validate, decoration: box("Rent / EMI")),
              const SizedBox(height: 15),
              TextFormField(controller: food, validator: validate, decoration: box("Food Expenses")),
              const SizedBox(height: 15),
              TextFormField(controller: transport, validator: validate, decoration: box("Transport Expenses")),
              const SizedBox(height: 15),
              TextFormField(controller: others, validator: validate, decoration: box("Other Expenses")),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final data = BudgetData(
                      income: double.parse(income.text),
                      rent: double.parse(rent.text),
                      food: double.parse(food.text),
                      transport: double.parse(transport.text),
                      others: double.parse(others.text),
                    );

                    Navigator.pushNamed(context, '/result', arguments: data);
                  }
                },
                child: const Text("Calculate Balance"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
