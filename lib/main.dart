import 'package:flutter/material.dart';
import 'package:note_app_using_sql/screen/addnotes.dart';
import 'package:note_app_using_sql/screen/notescreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Notescreen(), debugShowCheckedModeBanner: false);
  }
}
