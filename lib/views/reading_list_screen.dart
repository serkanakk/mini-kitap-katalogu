import 'package:flutter/material.dart';
import 'package:kutuphane_katalog_app/models/book_model.dart';
import 'package:kutuphane_katalog_app/services/shared_preferences_service.dart';

class ReadingListScreen extends StatefulWidget {
  const ReadingListScreen({super.key});

  @override
  State<ReadingListScreen> createState() => _ReadingListScreenState();
}

class _ReadingListScreenState extends State<ReadingListScreen> {
  List<BookModel> readingList = [];

  @override
  void initState() {
    super.initState();
    loadBooks();
  }

  Future<void> loadBooks() async {
    readingList = await SharedPreferencesService.loadReadingList();

    setState(() {});
  }

  Future<void> deleteBook(int index) async {
    readingList.removeAt(index);

    await SharedPreferencesService.saveReadingList(readingList);

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Kitap okuma listesinden kaldırıldı.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Okuma Listem (${readingList.length})"),
        centerTitle: true,
      ),
      body: readingList.isEmpty
          ? const Center(
              child: Text(
                "Henüz okuma listenize kitap eklemediniz.",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: readingList.length,
              itemBuilder: (context, index) {
                final book = readingList[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: Image.network(
                      book.imageUrl,
                      width: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.menu_book);
                      },
                    ),
                    title: Text(book.title),
                    subtitle: Text(book.author),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        deleteBook(index);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
