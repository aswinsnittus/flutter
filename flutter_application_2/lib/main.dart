import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "ListViewDemo",
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Custom List View',
            style: TextStyle(letterSpacing: 10),
          ),
        ),
        body: ListView(
          children: [
            MyListItem(
              fruitname: "Apple",
              price: 180,
              image: 'assets/images/apple.jpg',
            ),
            MyListItem(
              fruitname: "Banana",
              price: 60,
              image: 'assets/images/banana.jpg',
            ),
            MyListItem(
              fruitname: "Orange",
              price: 120,
              image: 'assets/images/orange.jpg',
            ),
          ],
        ),
      ),
    );
  }
}

class MyListItem extends StatelessWidget {
  final String fruitname;
  final int price;
  final String image;

  const MyListItem({
    super.key,
    required this.fruitname,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(12),
      elevation: 5,
      child: ListTile(
        leading: Image.asset(image, width: 60, height: 60),
        title: Text(
          fruitname,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Price: ₹$price"),
        trailing: Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
