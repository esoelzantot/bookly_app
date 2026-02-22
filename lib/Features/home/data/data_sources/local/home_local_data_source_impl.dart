import 'package:bookly/Features/home/data/data_sources/local/home_local_data_source.dart';
import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/core/enums/hive_constants.dart';
import 'package:hive/hive.dart';

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  @override
// repository implementation
  List<BookEntity> getFeaturedBooks({int page = 0}) {
    Box<BookEntity> box =
        Hive.box<BookEntity>(HiveConstants.FEATURED_BOOKS_BOX);

    int length = box.length;

    int start = (page * HiveConstants.PAGE_SIZE);
    int end = (start + HiveConstants.PAGE_SIZE);

    // لو الـ box فاضي أو الـ start أكبر من الـ length يرجع empty list
    if (box.isEmpty || start >= length || end > length) return [];

    List<BookEntity> books =
        box.values.skip(start).take(HiveConstants.PAGE_SIZE).toList();

    return books;
  }

  @override
  List<BookEntity> getNewestBooks() {
    // TODO: implement getNewestBooks
    Box<BookEntity> box = Hive.box<BookEntity>(HiveConstants.NEWEST_BOOKS_BOX);
    List<BookEntity> books = box.values.toList();
    return books;
  }
}
