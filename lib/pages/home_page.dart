import 'package:flutter/material.dart';
import '../model/book.dart';
import 'add_book.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void togglePinjam(String id, bool currentStatus) async {
    await FirebaseFirestore.instance
        .collection('buku')
        .doc(id)
        .update({
      'dipinjam': !currentStatus,
    });
  }

  void hapusBook(String id) async {
    await FirebaseFirestore.instance
        .collection('buku')
        .doc(id)
        .delete();
  }

  void goToTambahBuku() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TambahBookPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Buku"),
        centerTitle: true,
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('buku').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("Belum ada data"));
          }

          var data = snapshot.data!.docs;

          if (data.isEmpty) {
            return const Center(
              child: Text("Belum ada buku 📚"),
            );
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              var doc = data[index];
              Book buku = Book.fromFirestore(doc.data(), doc.id);

              return Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                elevation: 3,
                child: ListTile(
                  title: Text(
                    buku.judul,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    buku.dipinjam ? "Dipinjam" : "Tersedia",
                    style: TextStyle(
                      color: buku.dipinjam ? Colors.red : Colors.green,
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ElevatedButton(
                        onPressed: () =>
                            togglePinjam(buku.id, buku.dipinjam),
                        child: Text(
                            buku.dipinjam ? "Kembalikan" : "Pinjam"),
                      ),
                      IconButton(
                        icon:
                            const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => hapusBook(buku.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: goToTambahBuku,
        child: const Icon(Icons.add),
      ),
    );
  }
}