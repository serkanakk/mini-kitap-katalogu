import 'package:flutter/material.dart';
import 'package:kutuphane_katalog_app/models/book_model.dart';
import 'package:kutuphane_katalog_app/services/shared_preferences_service.dart';

class BookDetailScreen extends StatefulWidget {
  final BookModel book;

  const BookDetailScreen({super.key, required this.book});

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  bool isAdded = false;

  @override
  void initState() {
    super.initState();
    checkBook();
  }

  Future<void> checkBook() async {
    List<BookModel> books = await SharedPreferencesService.loadReadingList();

    bool exists = books.any(
      (book) =>
          book.title == widget.book.title && book.author == widget.book.author,
    );

    setState(() {
      isAdded = exists;
    });
  }

  Future<void> addBook() async {
    List<BookModel> books = await SharedPreferencesService.loadReadingList();

    bool exists = books.any(
      (book) =>
          book.title == widget.book.title && book.author == widget.book.author,
    );

    if (!exists) {
      books.add(widget.book);

      await SharedPreferencesService.saveReadingList(books);

      setState(() {
        isAdded = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Kitap okuma listesine eklendi.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kitap Detayı"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.book.imageUrl,
                height: 300,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.menu_book, size: 150);
                },
              ),
            ),

            const SizedBox(height: 20),

            Text(
              widget.book.title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              "Yazar: ${widget.book.author}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "İlk Basım Yılı: ${widget.book.firstPublishYear ?? "-"}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 25),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "📖 Kısa Açıklama",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "${widget.book.title} kitabı, ${widget.book.author} tarafından yazılmıştır. "
              "İlk olarak ${widget.book.firstPublishYear ?? "bilinmeyen bir yılda"} yayımlanmıştır. "
              "Bu eser OpenLibrary veritabanında yer alan kitaplardan biridir.",
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isAdded ? null : addBook,
                icon: Icon(isAdded ? Icons.check : Icons.bookmark_add),
                label: Text(
                  isAdded ? "Okuma Listesine Eklendi" : "Okuma Listeme Ekle",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
