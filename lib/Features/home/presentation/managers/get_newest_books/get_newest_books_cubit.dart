import 'package:bloc/bloc.dart';
import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/Features/home/domain/use_cases/get_newest_books_use_case.dart';
import 'package:bookly/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'get_newest_books_state.dart';

class GetNewestBooksCubit extends Cubit<GetNewestBooksState> {
  final GetNewestBooksUseCase useCase;

  GetNewestBooksCubit({required this.useCase}) : super(GetNewestBooksInitial());

  Future<void> getFeaturedBooks() async {
    emit(GetNewestBooksLoading());
    Either<Failure, List<BookEntity>> result = await useCase.call();
    result.fold((failure) {
      emit(GetNewestBooksFailure(message: failure.message));
    }, (books) {
      emit(GetNewestBooksSuccess(books: books));
    });
  }
}
