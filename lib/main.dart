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
        // The Builder provides a fresh context located UNDER the Scaffold
        child: Builder(
          builder: (BuildContext innerContext) {
            return ElevatedButton(
              onPressed: () {
                //  Works! 'innerContext' is inside the Scaffold's body.
                Scaffold.of(innerContext).openDrawer();
              },
              child: const Text('Open Menu'),
            );
          },
        ),
      ),
      drawer: const Drawer(child: Center(child: Text('Drawer'))),
    );
  }
}
