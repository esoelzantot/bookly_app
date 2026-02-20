import 'package:bookly/Features/home/data/data_sources/remote/home_remote_data_source.dart';
import 'package:bookly/Features/home/data/models/book_model/book_model.dart';
import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/core/apis/api_endpoints.dart';
import 'package:bookly/core/apis/api_services.dart';
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final ApiServices api;
  HomeRemoteDataSourceImpl({required this.api});
  @override
  Future<List<BookEntity>> getFeaturedBooks() async {
    // TODO: implement getFeaturedBooks
    Map<String, dynamic> data = await api.get(endPoint: ApiEndpoints.getFeaturedBooks);
    List<BookEntity> books = getBooksList(data);
    return books;
  }

  @override
  Future<List<BookEntity>> getNewestBooks() async{
    // TODO: implement getNewestBooks
    Map<String, dynamic> data = await api.get(endPoint: ApiEndpoints.getNewestBooks);
    List<BookEntity> books = getBooksList(data);
    return books;
  }

  List<BookEntity> getBooksList(Map<String, dynamic> data) {
    List<BookEntity> books = [];
    for (var item in data['items']) {
      books.add(BookModel.fromJson(item));
    }
    return books;
  }
}