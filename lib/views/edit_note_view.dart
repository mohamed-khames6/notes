import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/cubits/cubit/notes_cubit.dart';
import 'package:notesapp/models/note_model.dart';
import 'package:notesapp/widgets/custom_appbar.dart';
import 'package:notesapp/widgets/custom_text_field.dart';

class EditNoteView extends StatefulWidget {
  const EditNoteView({super.key, required this.note});
  final NoteModel note;

  @override
  State<EditNoteView> createState() => _EditNoteViewState();
}

class _EditNoteViewState extends State<EditNoteView> {
  String? title, subTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomAppBar(
          onPressed: () {
            widget.note.title = title ?? widget.note.title;
            widget.note.supTitle = subTitle ?? widget.note.supTitle;
            BlocProvider.of<NotesCubit>(context).FetchAllNotes();
            widget.note.save();
            Navigator.pop(context);
          },
          pageTitle: 'Edit Note',
          iconText: 'Save',
          icon: Icons.check,
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 30),
          CustomTextField(
              onChanged: (value) {
                title = value;
              },
              hintName: widget.note.title),
          const SizedBox(height: 10),
          CustomTextField(
            onChanged: (value) {
              subTitle = value;
            },
            hintName: widget.note.supTitle,
            maxLines: 5,
          ),
        ],
      ),
    );
  }
}
