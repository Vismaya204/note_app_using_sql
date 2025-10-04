

import 'package:flutter/material.dart';
import 'package:note_app_using_sql/db/sqldatabase.dart';
import 'package:note_app_using_sql/model/notesql_model.dart';

class Editnotes extends StatefulWidget {
  final NotesqlModel note;
  const Editnotes({super.key, required this.note});

  @override
  State<Editnotes> createState() => _EditnotesState();
}

class _EditnotesState extends State<Editnotes> {
   late TextEditingController titlecontroller;
  late TextEditingController descriptioncontroller;

  @override
  void initState() {
    super.initState();
    titlecontroller = TextEditingController(text: widget.note.title);
    descriptioncontroller = TextEditingController(text: widget.note.discription);
  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller:titlecontroller,
              decoration: InputDecoration(
                hintText: "Title",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 10),
            TextField(controller: descriptioncontroller,
              decoration: InputDecoration(
                hintText: "Description",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: () {final updatedNote = NotesqlModel(
                  id: widget.note.id,
                  title: titlecontroller.text,
                  discription: descriptioncontroller.text,
                );
                Databasehelper.instance.UpdateNote(updatedNote, widget.note.id!);
               
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Note updated')),
                );
                Navigator.pop(context);
              },
              child: Text("Update",),
            ),
          ],
        ),
      ),
    );
  }
}
