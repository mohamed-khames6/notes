import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:notesapp/contstants.dart';
import 'package:notesapp/cubits/add_note_cubit/add_note_state.dart';
import 'package:notesapp/models/note_model.dart';

class AddNoteCubit extends Cubit<AddNotesState> {
  Color color = const Color(0xffbebebe);
  bool isLoading = false;

  AddNoteCubit() : super(AddNoteInitial());

  // Method to update the selected color
  void updateColor(Color newColor) {
    color = newColor;
    emit(ColorUpdated(newColor)); // Emit a state to notify the UI
  }

  // Method to add a note
  Future<void> addNote(NoteModel note) async {
    note.color = color.value; // Use the selected color's value
    try {
      emit(AddNotesLoading());
      var notesBox = Hive.box<NoteModel>(kNotesBox);
      await notesBox.add(note);
      emit(AddNoteSuccess());
    } catch (e) {
      emit(AddNotesFailure(e.toString()));
    }
  }
}