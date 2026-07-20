import 'package:flutter/material.dart';
import 'package:kutuphane_katalog_app/components/book_card.dart';
import 'package:kutuphane_katalog_app/models/book_model.dart';
import 'package:kutuphane_katalog_app/services/api_service.dart';
import 'package:kutuphane_katalog_app/views/book_detail_screen.dart';
import 'package:kutuphane_katalog_app/views/login_screen.dart';
import 'package:kutuphane_katalog_app/views/reading_list_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;

  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<BookModel> allBooks = [];
  List<BookModel> filteredBooks = [];

  final TextEditingController searchController = TextEditingController();

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getBooks();
  }

  Future<void> getBooks() async {
    try {
      allBooks = await ApiService.getBooks();

      setState(() {
        filteredBooks = allBooks;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Kitaplar yüklenirken hata oluştu.")),
      );
    }
  }

  void searchBook(String value) {
    setState(() {
      filteredBooks = allBooks.where((book) {
        return book.title.toLowerCase().contains(value.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: "Çıkış Yap",
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            );
          },
        ),
        title: const Text("Kütüphane Kataloğu"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark),
            tooltip: "Okuma Listem",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReadingListScreen()),
              );
            },
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hoş Geldin, ${widget.username} 👋",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: searchController,
                    decoration: const InputDecoration(
                      hintText: "Kitap Ara",
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: searchBook,
                  ),

                  const SizedBox(height: 15),

                  Expanded(
                    child: GridView.builder(
                      itemCount: filteredBooks.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.58,
                          ),
                      itemBuilder: (context, index) {
                        final book = filteredBooks[index];

                        return BookCard(
                          book: book,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BookDetailScreen(book: book),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
