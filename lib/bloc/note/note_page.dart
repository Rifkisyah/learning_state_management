import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learning_state_management/bloc/note/note_cubit.dart';
import 'package:learning_state_management/bloc/note/note_list_state.dart';
import 'note_view.dart';

class NotePage extends StatelessWidget {
  const NotePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NoteCubit(const ListState()),
      child: const NoteView(),
    );
  }
}
