import 'package:equatable/equatable.dart';

class SearchMovies extends Equatable {
  final String title;
  final String backdropPath;
  final int id;
  final String overview;

  const SearchMovies({
    required this.title,
    required this.backdropPath,
    required this.id,
    required this.overview,
  });

  @override
  List<Object?> get props => [
        title,
        backdropPath,
        id,
      overview
      ];
}
