import 'package:bookly/Features/home/data/data_sources/local/home_local_data_source.dart';
import 'package:bookly/Features/home/domain/entities/book_entity.dart';
class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  @override
  List<BookEntity> getFeaturedBooks()  {
    // TODO: implement getFeaturedBooks
    List<BookEntity> books = [];
    return books;
  }

  @override
  List<BookEntity> getNewestBooks() {
    // TODO: implement getNewestBooks
    List<BookEntity> books = [];
    return books;
  }

}