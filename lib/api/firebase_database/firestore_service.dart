import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  // get collection of notes
  final CollectionReference notes = FirebaseFirestore.instance.collection(
    "notes",
  );

  // 1: GET COLLECTION NOTES
  Future<void> addNote(String note) {
    return notes.add({'note': note, 'timestamp': Timestamp.now()});
  }

  // 2: CREATE: CREATE A NEW NOTE
  Stream<QuerySnapshot> getNotesStream() {
    final notesStream = notes
        .orderBy('timestamp', descending: true)
        .where('note', arrayContainsAny: ['meat'])
        .snapshots();

    return notesStream;
  }

  // 3: UPDATE: UPDATE NOTES GIVEN A DOC ID
  Future<void> updateNote(String docID, String newNote) {
    return notes.doc(docID).update({
      'note': newNote,
      'timestamp': Timestamp.now(),
    });
  }

  // DELETE A NOTE GIVEN A DOC ID
  Future<void> deleteNote({String? docID}) {
    return notes.doc(docID).delete();
  }
}
