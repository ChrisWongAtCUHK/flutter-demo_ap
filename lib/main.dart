import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: StreamBuilderExample());
  }
}

class StreamBuilderExample extends StatefulWidget {
  const StreamBuilderExample({super.key});

  @override
  State<StreamBuilderExample> createState() => _StreamBuilderExampleState();
}

class _StreamBuilderExampleState extends State<StreamBuilderExample> {
  // 1. Define a function that creates a stream.
  // In a real app, this could come from Firebase Firestore, WebSockets, or a bluetooth device.
  Stream<int> _countTimerStream() async* {
    int count = 0;
    while (true) {
      await Future.delayed(const Duration(seconds: 1));
      yield ++count; // Sends out the new value down the stream pipe
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('StreamBuilder Example')),
      body: Center(
        child: StreamBuilder<int>(
          // 2. Pass your stream to the widget
          stream: _countTimerStream(),
          // 3. The builder function handles the logic based on stream status
          builder: (BuildContext context, AsyncSnapshot<int> snapshot) {
            // Check state 1: Did an error happen?
            if (snapshot.hasError) {
              return Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              );
            }

            // Check state 2: Is the stream active and delivering data?
            switch (snapshot.connectionState) {
              case ConnectionState.none:
                return const Text('Not connected to any stream.');
              case ConnectionState.waiting:
                return const CircularProgressIndicator(); // Show loading while waiting for the first item
              case ConnectionState.active:
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Stream Status: Active (Ticking)',
                      style: TextStyle(color: Colors.green),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${snapshot.data}',
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                );
              case ConnectionState.done:
                return const Text('Stream finished successfully!');
            }
          },
        ),
      ),
    );
  }
}
