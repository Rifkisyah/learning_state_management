import 'package:flutter_bloc/flutter_bloc.dart';

import 'note_list_state.dart';

class NoteCubit extends Cubit<ListState>{
  NoteCubit(super.initialState);

  // add note
  void addNote(String note) => emit(state.copyWith(notes: [...state.notes, note]));

  // fetch notes
  void fetchNotes() async {
    emit(state.copyWith(notes: state.notes.reversed.toList()));
  }
}