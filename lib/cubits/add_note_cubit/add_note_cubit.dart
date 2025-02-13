import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:notesapp/contstants.dart';
import 'package:notesapp/cubits/add_note_cubit/add_note_state.dart';
import 'package:notesapp/models/note_model.dart';

class AddNoteCubit extends Cubit<AddNotesState> {
  bool isLoading = false;
  AddNoteCubit() : super(AddNoteInitial());
  AddNote(NoteModel note) async {
    try {
      emit(AddNotesLoading());
      var notesBox = Hive.box<NoteModel>(kNotesBox);
      await notesBox.add(note);
      emit(AddNoteSuccess());
      // BlocProvider.of<NotesCubit>(context).FetchAllNotes();
    } catch (e) {
      emit(AddNotesFailure(e.toString()));
    }
  }
}
