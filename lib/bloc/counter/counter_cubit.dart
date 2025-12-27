import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int>{
  CounterCubit(super.initialState);

  //incrementing
   void increment() => emit(state + 1);

  // decrementing
  void decrement() => emit(state - 1);

  // on state changes
  @override
  void onChange(Change<int> change){
    super.onChange(change);
    print('value changed');
  }
}