import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:timer/features/timer/application/timer_bloc.dart';
import 'package:timer/features/timer/presentation/widgets/actions_buttons.dart';
import 'package:timer/features/timer/presentation/widgets/background.dart';
import 'package:timer/features/timer/presentation/widgets/laps_view.dart';
import 'package:timer/features/timer/presentation/widgets/timer_text.dart';

/// The TimerView class in Dart defines a widget for displaying a timer with associated actions in a
/// responsive layout.
class TimerView extends StatefulWidget {
  const TimerView({super.key});

  @override
  State<TimerView> createState() => _TimerViewState();
}

class _TimerViewState extends State<TimerView> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Timer')),
      body: BlocListener<TimerBloc, TimerState>(
        listener: (context, state) {
          if (state is TimerFinished) {
            // Ensure you have a sound file at assets/sounds/notification.mp3
            _audioPlayer.play(AssetSource('sounds/djbit.mp3'));
          }
          if (state is TimerInitial) {
            _audioPlayer.stop();
          }
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isPortrait = constraints.maxHeight > constraints.maxWidth;
            final verticalPadding = isPortrait
                ? constraints.maxHeight * 0.1
                : constraints.maxHeight * 0.05;
            return Stack(
              children: [
                const Background(),
                _TimerView(verticalPadding: verticalPadding),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The _TimerView class is a StatelessWidget in Dart that displays a TimerText widget with specified
/// vertical padding and ActionButtons below it.
class _TimerView extends StatelessWidget {
  const _TimerView({required this.verticalPadding});

  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(vertical: verticalPadding),
              child: const Center(child: TimerText()),
            ),
            const ActionsButtons(),
            BlocBuilder<TimerBloc, TimerState>(
              builder: (context, state) {
                if (state is TimerTicking && state.laps.isNotEmpty) {
                  return LapsView(laps: state.laps);
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}