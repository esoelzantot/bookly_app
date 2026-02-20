import 'package:bookly/Features/home/data/data_sources/local/home_local_data_source.dart';
import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/core/enums/hive_enums.dart';
import 'package:hive/hive.dart';

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  @override
  List<BookEntity> getFeaturedBooks() {
    // TODO: implement getFeaturedBooks
    Box<BookEntity> box = Hive.box<BookEntity>(HiveEnums.FEATURED_BOOKS_BOX);
    List<BookEntity> books = box.values.toList();
    return books;
  }

  @override
  List<BookEntity> getNewestBooks() {
    // TODO: implement getNewestBooks
    Box<BookEntity> box = Hive.box<BookEntity>(HiveEnums.NEWEST_BOOKS_BOX);
    List<BookEntity> books = box.values.toList();
    return books;
  }
}
