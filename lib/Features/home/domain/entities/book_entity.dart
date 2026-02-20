class BookEntity {
  final String bookId;
  final String title;
  final String author;
  final String image;
  final num rating;
  final num price;

  BookEntity({
    required this.bookId,
    required this.title,
    required this.author,
    required this.image,
    required this.rating,
    required this.price,
  });
}