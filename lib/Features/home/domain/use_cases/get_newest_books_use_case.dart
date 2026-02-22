import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/Features/home/domain/repos/home_repo.dart';
import 'package:bookly/core/errors/failure.dart';
import 'package:bookly/core/utils/use_case.dart';
import 'package:dartz/dartz.dart';

class GetNewestBooksUseCase extends UseCase<List<BookEntity>, void> {
  final HomeRepo repo;

  GetNewestBooksUseCase({required this.repo});

  @override
  Future<Either<Failure, List<BookEntity>>> call([void params]) async {
    // TODO: implement call
    return await repo.getNewestBooks();
  }
}
