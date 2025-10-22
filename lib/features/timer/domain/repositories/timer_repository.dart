/// The `TimerRepository` class is an abstract class that defines a contract for a timer repository.
abstract class TimerRepository {
  Stream<int> ticker();
}
