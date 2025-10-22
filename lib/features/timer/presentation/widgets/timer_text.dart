import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:timer/features/timer/application/timer_bloc.dart';
import 'package:timer/features/timer/presentation/widgets/timer_progress_indicator.dart';

/// The TimerText class is a StatelessWidget in Dart that displays a timer in minutes and seconds
/// format.
class TimerText extends StatelessWidget {
  const TimerText({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TimerBloc>().state;
    final duration = state.duration;

    final minutesStr = ((duration / 60) % 60).floor().toString().padLeft(
      2,
      '0',
    );
    final secondsStr = (duration % 60).floor().toString().padLeft(2, '0');

    double progress = 0.0;
    if (state is TimerTicking) {
      progress = 1 - (state.duration / state.initialDuration);
    } else if (state is TimerFinished) {
      progress = 1.0;
    }

    return Stack(
      alignment: Alignment.center,
      children: [
        TimerProgressIndicator(progress: progress),
        Text(
          '$minutesStr:$secondsStr',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ],
    );
  }
}