
import 'package:flutter/material.dart';

class LapsView extends StatelessWidget {
  const LapsView({super.key, required this.laps});

  final List<int> laps;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      child: ListView.builder(
        itemCount: laps.length,
        itemBuilder: (context, index) {
          final lap = laps[index];
          return ListTile(
            leading: Text('#${index + 1}'),
            title: Text('$lap seconds'),
          );
        },
      ),
    );
  }
}
