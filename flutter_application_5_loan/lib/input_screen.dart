import 'package:flutter/material.dart';
import 'loan_model.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final age = TextEditingController();
  final salary = TextEditingController();
  final debts = TextEditingController();
  final request = TextEditingController();

  InputDecoration box(String label) =>
      InputDecoration(labelText: label, border: const OutlineInputBorder());

  String? validate(String? v) {
    if (v == null || v.isEmpty) return "Required";
    return null;
  }

  String? validateNum(String? v) {
    if (v == null || v.isEmpty) return "Required";
    if (double.tryParse(v) == null) return "Enter valid number";
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Customer Details")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: name, validator: validate, decoration: box("Name")),
              const SizedBox(height: 15),
              TextFormField(controller: age, validator: validateNum, decoration: box("Age")),
              const SizedBox(height: 15),
              TextFormField(controller: salary, validator: validateNum, decoration: box("Monthly Salary")),
              const SizedBox(height: 15),
              TextFormField(controller: debts, validator: validateNum, decoration: box("Existing Debts / EMI")),
              const SizedBox(height: 15),
              TextFormField(controller: request, validator: validateNum, decoration: box("Loan Amount Requested")),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final data = LoanData(
                      name: name.text,
                      age: int.parse(age.text),
                      salary: double.parse(salary.text),
                      debts: double.parse(debts.text),
                      request: double.parse(request.text),
                    );

                    Navigator.pushNamed(context, '/result', arguments: data);
                  }
                },
                child: const Text("Check Eligibility"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
