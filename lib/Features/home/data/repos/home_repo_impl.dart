import 'package:bookly/Features/home/data/data_sources/local/home_local_data_source_impl.dart';
import 'package:bookly/Features/home/data/data_sources/remote/home_remote_data_source_impl.dart';
import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/Features/home/domain/repos/home_repo.dart';
import 'package:bookly/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImpl extends HomeRepo {
  final HomeRemoteDataSourceImpl remote;
  final HomeLocalDataSourceImpl local;

  HomeRepoImpl({required this.remote, required this.local});

  @override
  Future<Either<Failure, List<BookEntity>>> getFeaturedBooks(
      {int page = 0}) async {
    // TODO: implement getFeaturedBooks
    try {
      List<BookEntity> localBooks = local.getFeaturedBooks(page: page);
      if (localBooks.isNotEmpty) {
        return right(localBooks);
      } else {
        List<BookEntity> remoteBooks =
            await remote.getFeaturedBooks(page: page);
        return right(remoteBooks);
      }
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString(), 400));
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
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString(), 400));
    }
  }
}
