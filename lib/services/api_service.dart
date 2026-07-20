import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:kutuphane_katalog_app/models/book_model.dart';

class ApiService {
  static Future<List<BookModel>> getBooks() async {
    final url = Uri.parse(
      "https://openlibrary.org/search.json?q=book&limit=30",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      List books = data["docs"];

      return books.map((book) => BookModel.fromJson(book)).toList();
    } else {
      throw Exception("Kitaplar yüklenemedi.");
    }
  }
}
