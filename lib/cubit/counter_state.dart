part of 'counter_cubit.dart';

@immutable
sealed class CounterState {
  final int  counter ;

  const CounterState( this.counter);
}

final class CounterInitial extends CounterState {
  const CounterInitial(super.counter);
}
class CounterIncrement extends CounterState {
  const CounterIncrement(super.counter);
}
class CounterDecrement extends CounterState {
  const CounterDecrement(super.counter);
}