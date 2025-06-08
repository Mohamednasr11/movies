import '../../domain/entities/movie_now_playing.dart';

class MoviesModel extends Movie {
  const MoviesModel(
      {required super.id,
      required super.releaseDate,
      required super.title,
      required super.overview,
      required super.backdropPath,
      required super.voteAverage,
      required super.genreIds
      });

  factory MoviesModel.fromJson(Map<String, dynamic> json) {
    return MoviesModel(
      id: json['id'],
      releaseDate: json['release_date'],
      title: json['title'],
      overview: json['overview'],
      backdropPath: json['backdrop_path'],
      voteAverage: (json['vote_average']).toDouble(),
      genreIds: List<int>.from(json['genre_ids'].map((e) => e)),
    );
  }

  Movie toEntity() {
    return Movie(
      id: id,
      title: title,
      overview: overview,
      releaseDate: releaseDate,
      voteAverage: voteAverage,
      backdropPath: backdropPath,
      genreIds: genreIds,
    );
  }
}
