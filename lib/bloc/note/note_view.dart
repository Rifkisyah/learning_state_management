import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'note_cubit.dart';
import 'note_list_state.dart';

class NoteView extends StatefulWidget {
  const NoteView({super.key});

  @override
  State<NoteView> createState() => _NoteViewState();
}

class _NoteViewState extends State<NoteView> {
  final TextEditingController noteValue = TextEditingController();

  @override
  void dispose() {
    noteValue.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notes',
          style: TextStyle(fontSize: 24, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // notes list
          Expanded(
            child: BlocBuilder<NoteCubit, ListState>(
              builder: (context, state) {
                if (state.notes.isEmpty) {
                  return const Center(child: Text('No notes yet'));
                }

                return ListView.builder(
                  itemCount: state.notes.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(state.notes[index]),
                    );
                  },
                );
              },
            ),
          ),

          // add note
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: noteValue,
                    decoration: const InputDecoration(
                      hintText: 'Add a note',
                      icon: Icon(Icons.note_add),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    if (noteValue.text.isNotEmpty) {
                      context.read<NoteCubit>().addNote(noteValue.text);
                      noteValue.clear();
                    }
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

