import 'package:flutter/material.dart';
import 'package:notes_app/Pages/notePage.dart';
import 'package:notes_app/models/note_database.dart';
import 'package:notes_app/theme/themeProvider.dart';
import 'package:provider/provider.dart';

void main() async {
  //initialize note isar database
  WidgetsFlutterBinding.ensureInitialized();
  await NoteDatabase.initialize();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => NoteDatabase()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Notepage(),
      theme: Provider.of<ThemeProvider>(context).themeData,
    );
  }
}
