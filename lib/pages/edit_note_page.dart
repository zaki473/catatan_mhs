import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../services/note_service.dart';

class EditNotePage extends StatefulWidget {
  final NoteModel note;
  const EditNotePage({super.key, required this.note});

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  final NoteService _noteService = NoteService();

  @override
  void initState() {
    super.initState();
    // Mengisi controller dengan data catatan yang sudah ada
    _titleController = TextEditingController(text: widget.note.title);
    _contentController = TextEditingController(text: widget.note.content);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Catatan"),
        backgroundColor: Colors.teal, // Memberi warna pada AppBar
      ),
      body: SingleChildScrollView( // Agar bisa di-scroll
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch, // Membuat elemen memenuhi lebar
              children: [
                // Input field untuk Judul yang sudah dipercantik
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: "Judul",
                    hintText: "Edit judul catatan Anda",
                    prefixIcon: const Icon(Icons.title),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(color: Colors.teal, width: 2.0),
                    ),
                    filled: true,
                    fillColor: Colors.teal.withOpacity(0.05),
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Judul tidak boleh kosong' : null,
                ),
                const SizedBox(height: 16),
                // Input field untuk Isi Catatan yang sudah dipercantik
                TextFormField(
                  controller: _contentController,
                  maxLines: 8,
                  decoration: InputDecoration(
                    labelText: "Isi Catatan",
                    hintText: "Edit isi catatan di sini...",
                    prefixIcon: const Padding(
                      padding: EdgeInsets.only(bottom: 150), // Menyesuaikan posisi ikon
                      child: Icon(Icons.notes),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(color: Colors.teal, width: 2.0),
                    ),
                    alignLabelWithHint: true, // Membuat label sejajar dengan hint
                    filled: true,
                    fillColor: Colors.teal.withOpacity(0.05),
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Isi catatan tidak boleh kosong' : null,
                ),
                const SizedBox(height: 32),
                // Tombol "Perbarui" yang sudah dipercantik
                SizedBox(
                  height: 50,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.update),
                    label: const Text(
                      "Perbarui Catatan",
                      style: TextStyle(fontSize: 16),
                    ),
                    onPressed: () async {
                      // Jalankan validasi sebelum menyimpan
                      if (_formKey.currentState!.validate()) {
                        final updatedNote = NoteModel(
                          id: widget.note.id,
                          title: _titleController.text,
                          content: _contentController.text,
                          date: DateTime.now(), // Perbarui tanggal ke waktu saat ini
                        );
                        await _noteService.updateNote(widget.note.id, updatedNote);
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      elevation: 5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}