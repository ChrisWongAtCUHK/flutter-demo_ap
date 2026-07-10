import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: DismissibleListExample());
  }
}

class DismissibleListExample extends StatefulWidget {
  const DismissibleListExample({super.key});

  @override
  State<DismissibleListExample> createState() => _DismissibleListExampleState();
}

class _DismissibleListExampleState extends State<DismissibleListExample> {
  // Sample data list
  final List<String> _todoItems = List.generate(
    5,
    (index) => "Todo Task Item ${index + 1}",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Swipe to Delete')),
      body: ListView.builder(
        itemCount: _todoItems.length,
        itemBuilder: (context, index) {
          final item = _todoItems[index];

          return Dismissible(
            // 1. Unique key is mandatory
            key: Key(item),

            // 2. What happens when the item is swiped away
            onDismissed: (direction) {
              setState(() {
                _todoItems.removeAt(index);
              });

              // Show a snackbar with an undo option (optional)
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('$item dismissed')));
            },

            // 3. Background shown when swiping right (e.g., Delete action)
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 20.0),
              child: const Icon(Icons.delete, color: Colors.white),
            ),

            // 4. Content of the row
            child: ListTile(
              title: Text(item),
              subtitle: const Text('Swipe left or right to dismiss'),
            ),

            // 5. The Confirmation Guard
            confirmDismiss: (DismissDirection direction) async {
              return await showDialog<bool>(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text("Confirm Action"),
                    content: Text("Are you sure you want to delete $item?"),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.of(context).pop(false), // Returns false
                        child: const Text("CANCEL"),
                      ),
                      TextButton(
                        onPressed: () =>
                            Navigator.of(context).pop(true), // Returns true
                        child: const Text(
                          "DELETE",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
