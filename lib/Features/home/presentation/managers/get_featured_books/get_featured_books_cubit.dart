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

  Future<void> getFeaturedBooks() async {
    emit(GetFeaturedBooksLoading());
    Either<Failure, List<BookEntity>> result = await useCase.call();
    result.fold((failure) {
      emit(GetFeaturedBooksFailure(message: failure.message));
    }, (books) {
      emit(GetFeaturedBooksSuccess(books: books));
    });
  }
}
