part of 'get_newest_books_cubit.dart';

@immutable
sealed class GetNewestBooksState {}

final class GetNewestBooksInitial extends GetNewestBooksState {}

final class GetNewestBooksLoading extends GetNewestBooksState {}

final class GetNewestBooksSuccess extends GetNewestBooksState {
  final List<BookEntity> books;

  GetNewestBooksSuccess({required this.books});
}

final class GetNewestBooksFailure extends GetNewestBooksState {
  final String message;

  GetNewestBooksFailure({required this.message});
}
