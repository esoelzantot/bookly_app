import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/Features/home/presentation/managers/get_featured_books/get_featured_books_cubit.dart';
import 'package:bookly/Features/home/presentation/views/widgets/featured_books_list/featured_books_list_view.dart';
import 'package:bookly/Features/home/presentation/views/widgets/loading_indicator/featured_books_list_view_loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeaturedBooksListViewBlocConsumer extends StatefulWidget {
  const FeaturedBooksListViewBlocConsumer({super.key});

  @override
  State<FeaturedBooksListViewBlocConsumer> createState() =>
      _FeaturedBooksListViewBlocConsumerState();
}

class _FeaturedBooksListViewBlocConsumerState
    extends State<FeaturedBooksListViewBlocConsumer> {
  List<BookEntity> books = [];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GetFeaturedBooksCubit, GetFeaturedBooksState>(
      listener: (context, state) {
        if (state is GetFeaturedBooksSuccess) {
          books.addAll(state.books);
        }

        if (state is GetFeaturedBooksFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
            ),
          );
        }

        if (state is GetFeaturedBooksPaginationFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
            ),
          );
        }
      },
      builder: (context, state) {
        return const FeaturedBooksListViewLoadingIndicator();
        if (state is GetFeaturedBooksSuccess ||
            state is GetFeaturedBooksPaginationLoading ||
            state is GetFeaturedBooksPaginationFailure) {
          return FeaturedBooksListView(
            books: books,
          );
        } else if (state is GetFeaturedBooksFailure) {
          return FeaturedBooksListView(
            books: books,
          );
        } else {
          return const FeaturedBooksListViewLoadingIndicator();
        }
      },
    );
  }
}
