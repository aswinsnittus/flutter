import 'package:flutter/material.dart';
import 'input_screen.dart';
import 'result_screen.dart';

void main() {
  runApp(const BudgetApp());
}

class BudgetApp extends StatelessWidget {
  const BudgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Budget Manager",
      initialRoute: '/',
      routes: {
        '/': (context) => const InputScreen(),
        '/result': (context) => const ResultScreen(),
      },
    );
  }
}
