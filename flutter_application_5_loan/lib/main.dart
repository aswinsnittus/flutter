import 'package:flutter/material.dart';
import 'input_screen.dart';
import 'result_screen.dart';

void main() {
  runApp(const LoanApp());
}

class LoanApp extends StatelessWidget {
  const LoanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Loan Eligibility Checker",
      initialRoute: '/',
      routes: {
        '/': (context) => const InputScreen(),
        '/result': (context) => const ResultScreen(),
      },
    );
  }
}
