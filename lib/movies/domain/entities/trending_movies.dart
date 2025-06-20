import 'package:equatable/equatable.dart';

class TrendingMovies extends Equatable {
  /// The unique identifier for the movie.
  final int id;

  /// The official title of the movie.
  final String title;
  /// The path to the movie's poster image.
  final String backdropPath;

  const TrendingMovies({
    required this.id,
     required this.title,
   required this.backdropPath,
  });

  @override
  List<Object?> get props => [id, title, backdropPath];
}