abstract class AppConstants {
  static const String appName = 'Movie App';
  static const String apiKey = '77d8ef1830e446022ee65ba11fd52bfa';
  static const String imageUrlPrefix = 'https://image.tmdb.org/t/p/w500';
  static const String baseUrl = 'api.themoviedb.org';
  static const String recommendedMoviesEndpoint = '/3/movie/top_rated';
  static const String popularMoviesEndpoint = '/3/movie/popular';
  static const String releaseMoviesEndpoint = '/3/movie/upcoming';
  static const String searchMoviesEndpoint = '/3/search/movie';
  static const String detailsMoviesEndpoint = '/3/movie/-ID-';
  static const String similarMoviesEndpoint = '/3/movie/-ID-/similar';
}
