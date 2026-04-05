import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TambahBookPage extends StatefulWidget {
  const TambahBookPage({super.key});

  @override
  State<TambahBookPage> createState() => _TambahBookPageState();
}

class _TambahBookPageState extends State<TambahBookPage> {
  final TextEditingController _controller = TextEditingController();

  void simpan() async {
    if (_controller.text.isEmpty) return;

    await FirebaseFirestore.instance.collection('buku').add({
      'judul': _controller.text,
      'dipinjam': false,
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Buku")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Judul Buku",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: simpan,
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}