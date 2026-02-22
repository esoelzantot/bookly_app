import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/Features/home/domain/repos/home_repo.dart';
import 'package:bookly/core/errors/failure.dart';
import 'package:bookly/core/utils/use_case.dart';
import 'package:dartz/dartz.dart';

class GetFeaturedBooksUseCase extends UseCase<List<BookEntity>, int> {
  final HomeRepo repo;

  GetFeaturedBooksUseCase({required this.repo});

  @override
  Future<Either<Failure, List<BookEntity>>> call([int page = 0]) async {
    // TODO: implement call
    return await repo.getFeaturedBooks(page: page);
  }
}
