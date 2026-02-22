part of 'get_featured_books_cubit.dart';

@immutable
sealed class GetFeaturedBooksState {}

final class GetFeaturedBooksInitial extends GetFeaturedBooksState {}

final class GetFeaturedBooksLoading extends GetFeaturedBooksState {}

final class GetFeaturedBooksSuccess extends GetFeaturedBooksState {
  final List<BookEntity> books;

  GetFeaturedBooksSuccess({required this.books});
}

final class GetFeaturedBooksFailure extends GetFeaturedBooksState {
  final String message;

  GetFeaturedBooksFailure({required this.message});
}

// PAGINATION STATES
final class GetFeaturedBooksPaginationLoading extends GetFeaturedBooksState {}

final class GetFeaturedBooksPaginationFailure extends GetFeaturedBooksState {
  final String message;

  GetFeaturedBooksPaginationFailure({required this.message});
}
