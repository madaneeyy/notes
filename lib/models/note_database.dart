import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:notes_app/models/note.dart';
import 'package:path_provider/path_provider.dart';

class NoteDatabase extends ChangeNotifier {
  static late Isar isar;

  //Initialize-Database
  static Future<void> initialize() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open([NoteSchema], directory: dir.path);
  }

  final List<Note> currentNotes = [];

  // Create a note and save to db
  Future<void> addNote(String textFromUser) async {
    //create a new note object
    final newNote = Note()..text = textFromUser;
    //above line is equivalent to:
    // Note newNote = Note();
    //newNote.text=textFromUser;
    //save to db
    await isar.writeTxn(() => isar.notes.put(newNote));
    //re-read from db
    fetchNotes();
  }

  //Read notes from db
  Future<void> fetchNotes() async {
    List<Note> fetchedNotes = await isar.notes.where().findAll();
    //isar.notes → the Note collection in your Isar database.

    //.where() → starts a query (in this case, no filter → means “get all”).

    //.findAll() → actually runs the query and gets all the notes from the database.

    //await → pauses the function until the data is fetched.

    //fetchedNotes → now holds a list of Note objects retrieved from the database.
    //Note note1 = Note()..text = "Buy milk";
    //Note note2 = Note()..text = "Learn Flutter";
    //List<Note> notesList = [note1, note2];

    currentNotes.clear(); //so that UI can update properly
    currentNotes.addAll(fetchedNotes);
    notifyListeners();
  }

  //update a note in db
  Future<void> updateNote(int id, String newText) async {
    final existingNote = await isar.notes.get(id);
    if (existingNote != null) {
      existingNote.text = newText;
      await isar.writeTxn(() => isar.notes.put(existingNote));
      await fetchNotes();
    }
  }

  //delete- a note from the db
  Future<void> deleteNote(int id) async {
    await isar.writeTxn(() => isar.notes.delete(id));
    await fetchNotes();
  }
}
