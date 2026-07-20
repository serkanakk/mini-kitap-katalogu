import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:kutuphane_katalog_app/models/book_model.dart';

class SharedPreferencesService {
  static const String readingListKey = "readingList";

  static Future<void> saveReadingList(List<BookModel> books) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> bookList = books
        .map((book) => jsonEncode(book.toJson()))
        .toList();

    await prefs.setStringList(readingListKey, bookList);
  }

  static Future<List<BookModel>> loadReadingList() async {
    final prefs = await SharedPreferences.getInstance();

    List<String>? bookList = prefs.getStringList(readingListKey);

    if (bookList == null) {
      return [];
    }

    return bookList
        .map((book) => BookModel.fromStorage(jsonDecode(book)))
        .toList();
  }
}
