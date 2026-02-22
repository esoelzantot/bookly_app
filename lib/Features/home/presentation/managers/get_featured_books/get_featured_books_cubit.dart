import 'package:bloc/bloc.dart';
import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/Features/home/domain/use_cases/get_featured_books_use_case.dart';
import 'package:bookly/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'get_featured_books_state.dart';

class GetFeaturedBooksCubit extends Cubit<GetFeaturedBooksState> {
  final GetFeaturedBooksUseCase useCase;

  GetFeaturedBooksCubit({required this.useCase})
      : super(GetFeaturedBooksInitial());

  Future<void> getFeaturedBooks({int page = 0}) async {
    (page == 0)
        ? emit(GetFeaturedBooksLoading())
        : emit(GetFeaturedBooksPaginationLoading());
    Either<Failure, List<BookEntity>> result = await useCase.call(page);
    result.fold((failure) {
      (page == 0)
          ? emit(GetFeaturedBooksFailure(message: failure.message))
          : emit(GetFeaturedBooksPaginationFailure(message: failure.message));
    }, (books) {
      emit(GetFeaturedBooksSuccess(books: books));
    });
  }
}
