import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: SizedBoxDemoScreen());
  }
}

class SizedBoxDemoScreen extends StatelessWidget {
  const SizedBoxDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SizedBox Practical Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome Back!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            // 1. USE CASE: Spacing (Empty Box as a vertical margin)
            const SizedBox(height: 10),

            const Text(
              'Sign in to your account to continue playing your local music.',
              style: TextStyle(color: Colors.grey),
            ),

            // Spacing before the button section
            const SizedBox(height: 30),

            // 2. USE CASE: Sizing a Child (Wrapper Box)
            // An ElevatedButton defaults to the width of its text.
            // Wrap it in a SizedBox to force it to a specific size!
            SizedBox(
              width: double
                  .infinity, // Forces the button to stretch to match the parent's full width
              height: 50, // Sets an exact height for the button
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Get Started'),
              ),
            ),

            const SizedBox(height: 15),

            // Side-by-Side Spacing (Empty Box as horizontal margin inside a Row)
            Row(
              children: [
                Expanded(child: Divider(thickness: 1)),
                // Horizontal spacing around the divider text
                const SizedBox(width: 10),
                const Text('OR'),
                const SizedBox(width: 10),
                Expanded(child: Divider(thickness: 1)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
