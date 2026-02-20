import 'package:bookly/Features/home/data/data_sources/local/home_local_data_source_impl.dart';
import 'package:bookly/Features/home/data/data_sources/remote/home_remote_data_source_impl.dart';
import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/Features/home/domain/repos/home_repo.dart';
import 'package:bookly/core/helpers/failure.dart';
import 'package:dartz/dartz.dart';

class HomeRepoImpl extends HomeRepo {
  final HomeRemoteDataSourceImpl remote;
  final HomeLocalDataSourceImpl local;

  HomeRepoImpl({required this.remote, required this.local});

  @override
  Future<Either<Failure, List<BookEntity>>> getFeaturedBooks() async {
    // TODO: implement getFeaturedBooks
    try {
      List<BookEntity> localBooks = local.getFeaturedBooks();
      if (localBooks.isNotEmpty) {
        return right(localBooks);
      } else {
        List<BookEntity> remoteBooks = await remote.getFeaturedBooks();
        return right(remoteBooks);
      }
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookEntity>>> getNewestBooks() async {
    // TODO: implement getNewestBooks
    try {
      List<BookEntity> localBooks = local.getNewestBooks();
      if (localBooks.isNotEmpty) {
        return right(localBooks);
      } else {
        List<BookEntity> remoteBooks = await remote.getNewestBooks();
        return right(remoteBooks);
      }
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }
}
