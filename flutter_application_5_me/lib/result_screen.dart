import 'package:flutter/material.dart';
import 'budget_model.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as BudgetData;

    double balance = data.income - (data.rent + data.food + data.transport + data.others);
    Color color = balance < 0 ? Colors.red : Colors.green;
    String msg = balance < 0 ? "You are overspending!" : "Good job!";

    return Scaffold(
      appBar: AppBar(title: const Text("Budget Result")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 5,
              child: ListTile(
                title: Text("Monthly Income: ₹${data.income}"),
                subtitle: Text("Rent: ₹${data.rent}\nFood: ₹${data.food}\nTransport: ₹${data.transport}\nOthers: ₹${data.others}"),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: color.withOpacity(0.2),
              child: ListTile(
                title: Text(
                  "Remaining Balance: ₹${balance.toStringAsFixed(2)}",
                  style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(msg, style: TextStyle(color: color)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
