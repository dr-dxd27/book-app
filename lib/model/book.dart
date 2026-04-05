class Book {
  String id;
  String judul;
  bool dipinjam;

  Book({
    required this.id,
    required this.judul,
    required this.dipinjam,
  });

  factory Book.fromFirestore(Map<String, dynamic> data, String id) {
    return Book(
      id: id,
      judul: data['judul'] ?? '',
      dipinjam: data['dipinjam'] ?? false,
    );
  }
}