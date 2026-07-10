import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Column SpaceBetween')),
        body: Container(
          color: Colors.grey[200],
          height: double.infinity,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text('Top Header', style: TextStyle(fontSize: 24)),
              const Icon(Icons.star, size: 50, color: Colors.amber),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Bottom Button'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
