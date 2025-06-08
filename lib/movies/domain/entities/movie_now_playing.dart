import 'package:equatable/equatable.dart';

/// Represents a movie entity that is currently playing in theaters.
///
/// This model is used to structure data fetched from an API (e.g., TMDb)
/// for movies that are part of the "Now Playing" list.
///
/// It extends [Equatable] to allow for easy value-based comparison
/// of [MovieNowPlaying] instances. This is particularly useful for
/// state management, testing, and when working with collections.
class Movie extends Equatable {
  final String releaseDate ;
  /// The unique identifier for the movie.
  /// Example: `12345`
  final int id;

  /// The official title of the movie.
  /// Example: `"The Super Mario Bros. Movie"`
  final String title;

  /// A brief summary or plot description of the movie.
  /// Example: `"A plumber named Mario travels through an underground labyrinth..."`
  final String overview;

  /// The path to the movie's poster image.
  ///
  /// This is typically a relative path provided by the API.
  /// You'll need to prepend a base image URL (often fetched from an API configuration endpoint)
  /// and an image size to construct the full image URL.
  /// Example: `"/qNBAXBIQlnOThrVvA6mA2B5ggV6.jpg"`
  final String backdropPath;

  /// The average vote score for the movie, typically on a scale of 0 to 10.
  /// Example: `7.8`
  final double voteAverage;

  /// A list of genre identifiers associated with the movie.
  ///
  /// These IDs can be used to look up genre names from a separate API endpoint
  /// (e.g., TMDb's `/genre/movie/list` endpoint).
  /// Example: `[16, 12, 35, 10751]` (representing Animation, Adventure, Comedy, Family)
  final List<int> genreIds;

  /// Constructs a [Movie] instance.
  ///
  /// All parameters are required to ensure data integrity when creating
  /// a movie object.
  const Movie({
    required this.id,
    required this.releaseDate,
    required this.title,
    required this.overview,
    required this.backdropPath,
    required this.voteAverage,
    required this.genreIds,
  });

  /// The list of properties that will be used to determine whether
  /// two instances of [Movie] are equal.
  ///
  /// Overriding this from [Equatable] allows for value-based equality.
  /// If two [Movie] instances have the same values for all these
  /// properties, they will be considered equal.
  @override
  List<Object?> get props => [
    id,
    title,
    overview,
    backdropPath,
    voteAverage,
    genreIds,
    releaseDate
  ];
}