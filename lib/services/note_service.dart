import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/note_model.dart';

class NoteService {
  final CollectionReference notesCollection =
      FirebaseFirestore.instance.collection('notes');

  Future<void> addNote(NoteModel note) async {
    try {
      await notesCollection.add(note.toMap());
      print("✅ Catatan berhasil ditambahkan ke Firestore");
    } catch (e, stack) {
      print("🔥 Gagal menambahkan catatan: $e");
      print(stack);
      rethrow;
    }
  }

  Stream<List<NoteModel>> getNotes() {
    return notesCollection.orderBy('date', descending: true).snapshots().map(
      (snapshot) {
        return snapshot.docs
            .map((doc) =>
                NoteModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
            .toList();
      },
    );
  }

  Future<void> updateNote(String id, NoteModel note) async {
    await notesCollection.doc(id).update(note.toMap());
  }

  Future<void> deleteNote(String id) async {
    await notesCollection.doc(id).delete();
  }
}
