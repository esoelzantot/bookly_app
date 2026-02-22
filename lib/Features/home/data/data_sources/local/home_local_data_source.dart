import 'package:bookly/Features/home/domain/entities/book_entity.dart';

abstract class HomeLocalDataSource {
  List<BookEntity> getFeaturedBooks({int page = 0});

  List<BookEntity> getNewestBooks();
}
