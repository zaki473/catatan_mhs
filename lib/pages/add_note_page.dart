import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../services/note_service.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final NoteService _noteService = NoteService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Catatan Baru"),
        backgroundColor: Colors.teal, // Memberi warna pada AppBar
      ),
      body: SingleChildScrollView( // Agar bisa di-scroll jika konten panjang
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
                    hintText: "Masukkan judul catatan Anda",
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
                      value!.isEmpty ? 'Judul tidak boleh kosong' : null,
                ),
                const SizedBox(height: 16),
                // Input field untuk Isi Catatan yang sudah dipercantik
                TextFormField(
                  controller: _contentController,
                  maxLines: 8, // Memberi lebih banyak ruang untuk konten
                  decoration: InputDecoration(
                    labelText: "Isi Catatan",
                    hintText: "Tuliskan isi catatan di sini...",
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
                      value!.isEmpty ? 'Isi catatan tidak boleh kosong' : null,
                ),
                const SizedBox(height: 32),
                // Tombol Simpan yang sudah dipercantik
                SizedBox(
                  height: 50, // Memberi tinggi yang pas untuk tombol
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text(
                      "Simpan Catatan",
                      style: TextStyle(fontSize: 16),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final note = NoteModel(
                          id: '',
                          title: _titleController.text,
                          content: _contentController.text,
                          date: DateTime.now(),
                        );
                        await _noteService.addNote(note);
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal, // Warna latar tombol
                      foregroundColor: Colors.white, // Warna teks dan ikon
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      elevation: 5, // Memberi efek bayangan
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