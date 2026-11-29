import 'package:flutter/material.dart';
import 'package:untitled42/addnotes.dart';
import 'package:untitled42/home.dart';

import 'editnotes.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
        routes: {
          "addnotes": (context) => AddNotes(),
          "editnotes": (context) => EditNotes()},
    );
  }
}
