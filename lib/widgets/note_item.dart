import 'package:flutter/material.dart';
import 'package:todoapp/helper/hive_helper.dart';
import 'package:todoapp/widgets/note_detail.dart';

class NoteItem extends StatelessWidget {
  final String noteText;
  final int index;
  final VoidCallback onChanged;
  const NoteItem({
    super.key,
    required this.noteText,
    required this.index,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        insetPadding: const EdgeInsets.all(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // العنوان + زر الإغلاق
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Note Details",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.red),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ConstrainedBox(
                constraints: const BoxConstraints(
                  maxHeight: 300, 
                ),
                child: Scrollbar(
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    child: Text(
                      noteText,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
},

      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: double.infinity,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: const Color(0xffD4D9DC),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    noteText,
                    style: const TextStyle(fontSize: 18),
                    softWrap: true,
                  ),
                ),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        _showEditDialog(context);
                      },
                      child: const Icon(Icons.edit, color: Colors.blue),
                    ),
                    const SizedBox(width: 5),
                    InkWell(
                      onTap: () {
                        HiveHelper.removeNote(index);
                        onChanged();
                      },
                      child: const Icon(Icons.delete, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context) {
    final controller = TextEditingController(text: noteText);

    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text("Edit Note"),
            content: TextField(
              controller: controller,
              decoration: const InputDecoration(hintText: "Enter new note"),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  HiveHelper.updateNote(controller.text, index);
                  onChanged();
                  Navigator.pop(context);
                },
                child: const Text("Save"),
              ),
            ],
          ),
    );
  }
}
