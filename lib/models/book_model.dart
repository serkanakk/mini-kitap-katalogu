class BookModel {
  final String title;
  final String author;
  final int? coverId;
  final int? firstPublishYear;

  BookModel({
    required this.title,
    required this.author,
    this.coverId,
    this.firstPublishYear,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      title: json["title"] ?? "Bilinmeyen Kitap",
      author:
          (json["author_name"] != null &&
              (json["author_name"] as List).isNotEmpty)
          ? json["author_name"][0]
          : "Bilinmeyen Yazar",
      coverId: json["cover_i"],
      firstPublishYear: json["first_publish_year"],
    );
  }

  String get imageUrl {
    if (coverId == null) {
      return "https://via.placeholder.com/150x220?text=No+Cover";
    }

    return "https://covers.openlibrary.org/b/id/$coverId-L.jpg";
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "author": author,
      "coverId": coverId,
      "firstPublishYear": firstPublishYear,
    };
  }

  factory BookModel.fromStorage(Map<String, dynamic> json) {
    return BookModel(
      title: json["title"],
      author: json["author"],
      coverId: json["coverId"],
      firstPublishYear: json["firstPublishYear"],
    );
  }
}
