/// A class that holds constant values used throughout the application.
///
/// This helps in centralizing configuration and making it easier to manage
/// and update these values without scattering them across the codebase.
class AppConstants {

  /// The base URL for The Movie Database (TMDb) API.
  ///
  /// All API requests related to TMDb will use this as the starting point.
  /// For example, to get movie details, you might append 'movie/{movie_id}'.
  /// See TMDb API documentation for more details: https://developer.themoviedb.org/reference/intro/getting-started
  static const String apiBaseUrl = 'https://api.themoviedb.org/3/';

  /// The API key for accessing The Movie Database (TMDb) API.

  /// You can obtain your own API key by registering at https://www.themoviedb.org/signup
  /// and then requesting an API key from your account settings.
  static const String apiKey = '32534dfd9b5d3eb80b46ee95f44b0df1';
/// The path to fetch currently playing movies from TMDb API.
  /// This endpoint returns a list of movies that are currently playing in theaters.
  static const String nowPlayingMoviesPath = '$apiBaseUrl/movie/now_playing?api_key=$apiKey';
  /// The path to fetch popular movies from TMDb API.
  static const String popularMoviesPath = '$apiBaseUrl/movie/popular?api_key=$apiKey';
  /// The path to fetch top-rated movies from TMDb API.
  static const String topRatedMoviesPath = '$apiBaseUrl/movie/top_rated?api_key=$apiKey';
  /// The path to fetch movie details from TMDb API.
  static  String movieDetailsPath(int movieId) => '$apiBaseUrl/movie/$movieId?api_key=$apiKey';
  /// The path to fetch recommendations for a specific movie from TMDb API.
  static const String baseImageUrl = 'https://image.tmdb.org/t/p/w500';
  /// This endpoint returns a list of recommended movies based on the provided movie ID.
  static String recommendationsMoviesPath(int movieId) => '$apiBaseUrl/movie/$movieId/recommendations?api_key=$apiKey';
  /// Constructs the full image URL for a given image path.
  static String getImageUrl(String path) => '$baseImageUrl$path';

}