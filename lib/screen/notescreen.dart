import 'package:flutter/material.dart';
import 'package:note_app_using_sql/db/sqldatabase.dart';
import 'package:note_app_using_sql/model/notesql_model.dart';
import 'package:note_app_using_sql/screen/addnotes.dart';
import 'package:note_app_using_sql/screen/editnotes.dart';

class Notescreen extends StatefulWidget {
  const Notescreen({super.key});

  @override
  State<Notescreen> createState() => _NotescreenState();
}

class _NotescreenState extends State<Notescreen> {
  List<NotesqlModel> Notelist = [];
  @override
  void initState() {
    super.initState();
    fetchNotes();
  }

  Future<void> fetchNotes() async {
    final notes = await Databasehelper.instance.fetchnotes();
    setState(() {
      Notelist = notes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Notelist.isEmpty
          ? Center(child: Text("No Notes"))
          : ListView.builder(
              itemCount: Notelist.length,
              itemBuilder: (context, index) {
                final note = Notelist[index];
                return ListTile(
                  title: Text(note.title),
                  subtitle: Text(note.discription),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await Databasehelper.instance.deletenote(note.id!);
                          fetchNotes();
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.green),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>  Editnotes(note: note),
                            )
                          );
                          fetchNotes();
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Addnotes()),
          );
        },
      ),
    );
  }
}
