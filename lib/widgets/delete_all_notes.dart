import 'package:flutter/material.dart';
import 'package:todoapp/helper/hive_helper.dart';

class DeleteAllNotes extends StatelessWidget {
  const DeleteAllNotes({super.key, required this.onChanged});
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          ' Latest Tasks',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32),
            ),
          ),
          onPressed: () {
            HiveHelper.removeAllNote();
            onChanged();
          },
          child: const Text(
            'Delete All Notes',
            style: TextStyle(color: Colors.white, fontSize: 15),
          ),
        ),
      ],
    );
  }
}
