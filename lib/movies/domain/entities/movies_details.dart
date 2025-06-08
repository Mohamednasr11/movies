import 'package:equatable/equatable.dart';

import 'geners.dart';

class MoviesDetails extends Equatable {
  final String backdropPath;
  final String title;
  final String overview;
  final List<Genres> genres;
  final int id;
  final String releaseYear;
  final double voteAverage;
  final int runTime;


  const MoviesDetails({
    required this.backdropPath,
    required this.title,
    required this.overview,
    required this.genres,
    required this.id,
    required this.releaseYear,
    required this.voteAverage,
    required this.runTime,
  });

  @override
  List<Object?> get props =>  [
    backdropPath,
    title,
    overview,
    genres,
    id,
    releaseYear,
    voteAverage,
    runTime,
  ];
}
