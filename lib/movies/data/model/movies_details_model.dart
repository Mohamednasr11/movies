import '../../domain/entities/movies_details.dart';
import 'genres_model.dart';

class MoviesDetailsModel extends MoviesDetails {
  const MoviesDetailsModel({
    required super.backdropPath,
    required super.title,
    required super.overview,
    required super.genres,
    required super.id,
    required super.releaseYear,
    required super.voteAverage,
    required super.runTime,
  });

  factory MoviesDetailsModel.fromJson(Map<String, dynamic> json) {
    return MoviesDetailsModel(
      id: json['id'],
      title: json['title'],
      overview: json['overview'],
      backdropPath: json['backdrop_path'],
      genres: List<GenresModel>.from(
          json['genres'].map((e) => GenresModel.fromJson(e))),
      releaseYear: json['release_date'],
      voteAverage: (json['vote_average']).toDouble(),
      runTime: json['runtime'],
    );
  }

  MoviesDetails toEntity() {
    return MoviesDetails(
      id: id,
      title: title,
      overview: overview,
      backdropPath: backdropPath,
      genres: genres,
      releaseYear: releaseYear,
      voteAverage: voteAverage,
      runTime: runTime,
    );
  }
}
