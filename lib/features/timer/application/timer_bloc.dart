import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:timer/features/timer/domain/repositories/timer_repository.dart';

part 'timer_event.dart';
part 'timer_state.dart';

/// The TimerBloc class in Dart is responsible for managing timer events and states, utilizing a
/// TimerRepository for functionality like starting, ticking, pausing, and resetting timers.
class TimerBloc extends Bloc<TimerEvent, TimerState> {
  TimerBloc({required TimerRepository timerRepository})
    : _timerRepository = timerRepository,
      super(const TimerInitial(_duration)) {
    on<TimerStarted>(_onStarted);
    on<TimerTicked>(_onTicked);
    on<TimerPaused>(_onPaused);
    on<TimerReset>(_onReset);
    on<TimerLapped>(_onLapped);
  }

  final TimerRepository _timerRepository;
  static const int _duration = 60;

  StreamSubscription<int>? _tickerSubscription;

  @override
  Future<void> close() {
    _tickerSubscription?.cancel();
    return super.close();
  }

  void _onStarted(TimerStarted event, Emitter<TimerState> emit) {
    final initialDuration = event.duration;
    emit(TimerTicking(initialDuration, initialDuration));
    _tickerSubscription?.cancel();
    _tickerSubscription = _timerRepository.ticker().listen(
      (ticks) => add(TimerTicked(duration: initialDuration - ticks)),
    );
  }

  void _onTicked(TimerTicked event, Emitter<TimerState> emit) {
    final state = this.state;
    if (state is TimerTicking) {
      emit(
        event.duration > 0
            ? TimerTicking(event.duration, state.initialDuration, laps: state.laps)
            : const TimerFinished(),
      );
    }
  }

  void _onPaused(TimerPaused event, Emitter<TimerState> emit) {
    if (state is TimerTicking) {
      _tickerSubscription?.pause();
      emit(TimerInitial(state.duration));
    }
  }

  void _onReset(TimerReset event, Emitter<TimerState> emit) {
    _tickerSubscription?.cancel();
    emit(const TimerInitial(_duration));
  }

  void _onLapped(TimerLapped event, Emitter<TimerState> emit) {
    final state = this.state;
    if (state is TimerTicking) {
      final newLaps = List<int>.from(state.laps)..add(state.duration);
      emit(TimerTicking(state.duration, state.initialDuration, laps: newLaps));
    }
  }
}
