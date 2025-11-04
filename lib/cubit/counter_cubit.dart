import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:meta/meta.dart';

part 'counter_state.dart';

class CounterCubit extends HydratedCubit<CounterState> {
  CounterCubit() : super(CounterInitial(0));

//**************************************************************
  void increment() {

    emit(CounterIncrement(state.counter+1));
  }
  //*************************************************************
  void decrement() {

    emit(CounterDecrement( state.counter-1));
  }

  @override
  CounterState? fromJson(Map<String, dynamic> json) {
   return  CounterInitial(json['counter'] as int);
  }

  @override
  Map<String, dynamic>? toJson(CounterState state) {
   return {
     "counter":state.counter
   };

  }

}

