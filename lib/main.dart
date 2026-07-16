import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: MyHomeScreen());
  }
}

class MyHomeScreen extends StatelessWidget {
  const MyHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My App')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // ❌ CRASH! This 'context' belongs to 'MyHomeScreen', 
            // which is ABOVE the Scaffold in the widget tree. 
            // Flutter looks UP from 'MyHomeScreen' and can't find a Scaffold.
            Scaffold.of(context).openDrawer(); 
          },
          child: const Text('Open Menu'),
        ),
      ),
      drawer: const Drawer(child: Center(child: Text('Drawer'))),
    );
  }
}
