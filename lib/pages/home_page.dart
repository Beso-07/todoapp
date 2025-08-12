import 'package:flutter/material.dart';
import 'package:todoapp/helper/hive_helper.dart';
import 'package:todoapp/widgets/add_note_form.dart';
import 'package:todoapp/widgets/delete_all_notes.dart';
import 'package:todoapp/widgets/note_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Color kprimaryColor = const Color(0xffE5EAF0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kprimaryColor,
      appBar: AppBar(
        backgroundColor: kprimaryColor,
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'To Do List ',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Image.asset('assets/images/check-list.png', width: 40),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            AddNote(
              onChanged: () {
                setState(() {});
              },
            ),
            const SizedBox(height: 20),
            DeleteAllNotes(
              onChanged: () {
                setState(() {});
              },
            ),
            const SizedBox(height: 10),
            Expanded(
              // هنا بقى الscroll
              child: ListView.builder(
                itemCount: HiveHelper.myNotes.length,
                itemBuilder: (context, index) {
                  return NoteItem(
                    onChanged: () {
                      setState(() {});
                    },
                    noteText: HiveHelper.myNotes[index],
                    index: index,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
