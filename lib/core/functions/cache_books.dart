import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:hive/hive.dart';

void cacheBooksData({
  required List<BookEntity> books,
  required String boxName,
}) {
  Box<BookEntity> box = Hive.box<BookEntity>(boxName);
  box.addAll(books);
}
