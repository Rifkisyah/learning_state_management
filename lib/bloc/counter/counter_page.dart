import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_cubit.dart';
import 'counter_view.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(0),
      child: BlocListener<CounterCubit, int>(
        listener: (context, state) {
          // show popup infof when the number is even
          if (state % 2 == 0) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                content: const Text('The number is even'),
              ),
            );
          }
        },
        // show UI
        child: const CounterView(),
      ),
    );
  }
}
