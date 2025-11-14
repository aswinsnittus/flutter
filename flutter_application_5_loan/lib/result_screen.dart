import 'package:flutter/material.dart';
import 'loan_model.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as LoanData;

    double dti = (data.debts / data.salary) * 100;
    bool ageOK = data.age >= 21 && data.age <= 60;
    bool requestOK = data.request <= data.salary * 10;
    bool dtiOK = dti <= 60;

    bool eligible = ageOK && requestOK && dtiOK;

    Color color = eligible ? Colors.green : Colors.red;
    String msg = eligible ? "Loan Approved" : "Loan Not Eligible";

    return Scaffold(
      appBar: AppBar(title: const Text("Loan Result")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 5,
              child: ListTile(
                title: Text("Name: ${data.name}"),
                subtitle: Text("Age: ${data.age}\nSalary: ₹${data.salary}\nDebts: ₹${data.debts}\nRequested: ₹${data.request}"),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: color.withOpacity(0.2),
              child: ListTile(
                title: Text(
                  msg,
                  style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "DTI: ${dti.toStringAsFixed(2)}%",
                  style: TextStyle(color: color),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
