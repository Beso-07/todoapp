import 'package:flutter/material.dart';
import 'package:todoapp/helper/hive_helper.dart';

class AddNote extends StatefulWidget {
  AddNote({super.key, required this.onChanged});
  final VoidCallback onChanged;

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  final TextEditingController noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: noteController,
      decoration: InputDecoration(
        hintText: 'Add new task',
        hintStyle: const TextStyle(color: Colors.grey),
        suffixIcon: SizedBox(
          height: 48,
          width: 90,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffDF5D50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
              ),
            ),
            onPressed: () {
              HiveHelper.addNote(noteController.text);
              noteController.text = "";
              widget.onChanged();
            },
            child: const Text(
              'Add',
              style: TextStyle(color: Colors.white, fontSize: 15),
            ),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: BorderSide(color: Colors.grey.withOpacity(.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: BorderSide(color: Colors.grey.withOpacity(.5)),
        ),
      ),
    );
  }
}
