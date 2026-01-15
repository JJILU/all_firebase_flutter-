import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_all_services/api/firebase_database/firestore_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TodosDb extends StatefulWidget {
  const TodosDb({super.key});

  @override
  State<TodosDb> createState() => _TodosDbState();
}

class _TodosDbState extends State<TodosDb> {
  // firestore
  final FirestoreService firestoreService = FirestoreService();

  //  text controller
  final TextEditingController textController = TextEditingController();

  // open a dialog box to add a todo
  void showNoteBox({String? docID, String? oldNote}) {
    // pre-load text controller
    if (oldNote != null) {
      textController.text = oldNote;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: TextField(controller: textController),
        actions: [
          // button to save
          ElevatedButton(
            onPressed: () {
              if (docID == null) {
                // add new note
                firestoreService.addNote(textController.text);
              } else {
                // update an existing note
                firestoreService.updateNote(docID, textController.text);
              }

              // clear the text controller
              textController.clear();

              // close the box
              Navigator.pop(context);
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TODO")),
      floatingActionButton: FloatingActionButton(
        onPressed: showNoteBox,
        child: Icon(Icons.add),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: firestoreService.getNotesStream(),
        builder: (ctx, snapshot) {
          // if no data
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("error occured"));
          }

          //  if we have data, get all docs
          // if (snapshot.hasData) {
          List notesList = snapshot.data!.docs;

          // dislay as a list
          return ListView.builder(
            itemCount: notesList.length,
            itemBuilder: (ctx, index) {
              DocumentSnapshot note = notesList[index];
              String docID = note.id;

              Map<String, dynamic> data = note.data() as Map<String, dynamic>;

              return ListTile(
                subtitle: Text(
                  DateFormat(
                    'yyyy-MM-dd – kk:mm',
                  ).format((data['timestamp'] as Timestamp).toDate()),
                ),
                title: Text(data['note']),
                trailing: Wrap(
                  children: [
                    IconButton(
                    onPressed: () =>
                        showNoteBox(docID: docID, oldNote: data['note']),
                    icon: Icon(Icons.edit),
                  ),
                   IconButton(
                    onPressed: () =>
                        firestoreService.deleteNote(docID: docID),
                    icon: Icon(Icons.delete),
                  ),
                  ]
                ),
              );
            },
          );
          // }
        },
      ),
    );
  }
}
