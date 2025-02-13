import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/cubits/cubit/notes_cubit.dart';
import 'package:notesapp/models/note_model.dart';
import 'package:notesapp/widgets/note_item.dart';

class NotesListView extends StatelessWidget {
  const NotesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit, NotesState>(
      builder: (context, state) {
        if (state is NotesSuccess) {
          List<NoteModel> notes = BlocProvider.of<NotesCubit>(context).notes!;
          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = state.notes[index];
              return NoteItem(note: note);
            },
          );
        } else if (state is NotesLoading) {
          return const Center(child: CircularProgressIndicator());
        } else {
          return const Center(child: Text('No notes available'));
        }
      },
    );
  }
}
