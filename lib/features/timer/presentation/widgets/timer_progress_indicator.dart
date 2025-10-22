import 'package:flutter/material.dart';

class TimerProgressIndicator extends StatelessWidget {
  final double progress;

  const TimerProgressIndicator({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 200,
      child: CircularProgressIndicator(
        value: progress,
        strokeWidth: 10,
        backgroundColor: Colors.grey.shade300,
      ),
    );
  }
}
