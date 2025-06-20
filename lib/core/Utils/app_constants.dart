/// Movie Database API constants
class AppConstants {
  static const String apiBaseUrl = 'https://api.themoviedb.org/3/';
  static const String apiKey = '32534dfd9b5d3eb80b46ee95f44b0df1';

  static const String nowPlayingMoviesPath =
      '$apiBaseUrl/movie/now_playing?api_key=$apiKey';
  static const String popularMoviesPath =
      '$apiBaseUrl/movie/popular?api_key=$apiKey';
  static const String topRatedMoviesPath =
      '$apiBaseUrl/movie/top_rated?api_key=$apiKey';
  static const String trendingMoviesPath =
      '$apiBaseUrl/trending/movie/day?api_key=$apiKey';

  static String movieDetailsPath(int movieId) =>
      '$apiBaseUrl/movie/$movieId?api_key=$apiKey';

  static String recommendationsMoviesPath(int movieId) =>
      '$apiBaseUrl/movie/$movieId/recommendations?api_key=$apiKey';

  static String searchMoviesPath(String title) =>
      '$apiBaseUrl/search/movie?api_key=$apiKey&query=${Uri.encodeComponent(title)}';

  static const String baseImageUrl = 'https://image.tmdb.org/t/p/w500';
  static String getImageUrl(String path) => '$baseImageUrl$path';
}
/// Local backend API endpoints
class ApiUrls {
  static const baseURL = 'http://192.168.1.8:8080/';

  static const register = '${baseURL}auth/register';
  static const login = '${baseURL}auth/login';
  static const userProfile = '${baseURL}users/profile';
}

