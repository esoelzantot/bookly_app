import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/Features/home/presentation/managers/get_featured_books/get_featured_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../custom_book_item.dart';

class FeaturedBooksListView extends StatefulWidget {
  final List<BookEntity> books;

  const FeaturedBooksListView({
    super.key,
    required this.books,
  });

  @override
  State<FeaturedBooksListView> createState() => _FeaturedBooksListViewState();
}

class _FeaturedBooksListViewState extends State<FeaturedBooksListView> {
  late ScrollController _scrollController;
  bool _hasFetched = false;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() async {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    final isHalfReached = currentScroll >= maxScroll * 0.5;

    if (isHalfReached && !_hasFetched) {
      _hasFetched = true;
      await BlocProvider.of<GetFeaturedBooksCubit>(context)
          .getFeaturedBooks(page: _currentPage);
      _hasFetched = false; // Reset flag to allow future fetches
      _currentPage++;
    }
  }

  @override
  void didUpdateWidget(covariant FeaturedBooksListView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset flag when new books are loaded so we can trigger again later
    if (widget.books.length != oldWidget.books.length) {
      _hasFetched = false;
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * .3,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        itemCount: widget.books.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: CustomBookImage(
              imageUrl: widget.books[index].image,
            ),
          );
        },
      ),
    );
  }
}
