abstract class ApiEndpoints {
  static const String getFeaturedBooks =
      'volumes?Filtering=free-ebooks&q=programming';
  static const String getNewestBooks =
      '/volumes?Filtering=free-ebooks&Sorting=newest&q=programming';
}
