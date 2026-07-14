import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const MaterialApp(home: ScreenWithoutKeys()));

class ScreenWithoutKeys extends StatefulWidget {
  const ScreenWithoutKeys({super.key});

  @override
  State<ScreenWithoutKeys> createState() => _ScreenWithoutKeysState();
}

class _ScreenWithoutKeysState extends State<ScreenWithoutKeys> {
  late List<Widget> tiles;

  @override
  void initState() {
    super.initState();
    // Two stateful tiles containing random colors
    tiles = [
      StatefulColorTile(key: UniqueKey()),
      StatefulColorTile(key: UniqueKey()),
    ];
  }

  void swapTiles() {
    setState(() {
      tiles.insert(1, tiles.removeAt(0)); // Swap position 0 and 1
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Row(children: tiles)),
      floatingActionButton: FloatingActionButton(
        onPressed: swapTiles,
        child: const Icon(Icons.swap_horiz),
      ),
    );
  }
}

class StatefulColorTile extends StatefulWidget {
  const StatefulColorTile({super.key});

  @override
  _StatefulColorTileState createState() => _StatefulColorTileState();
}

class _StatefulColorTileState extends State<StatefulColorTile> {
  late Color myColor;

  @override
  void initState() {
    super.initState();
    myColor = Color(
      (Random().nextDouble() * 0xFFFFFF).toInt(),
    ).withOpacity(1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(width: 100, height: 100, color: myColor);
  }
}
