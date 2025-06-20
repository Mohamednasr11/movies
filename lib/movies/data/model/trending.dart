import '../../domain/entities/trending_movies.dart';

class TrendingMoviesModel extends TrendingMovies {
  const TrendingMoviesModel({
    required super.id,
    required super.backdropPath,
    required super.title
  });

  factory TrendingMoviesModel.fromJson(Map<String, dynamic> json) {
    return TrendingMoviesModel(
      title: json['title'],
      id: json['id'],
      backdropPath: json['backdrop_path'] ?? '/aEG09hZZEDZ23Y9WYI701W6Gwnb.jpg',
    );
  }

  TrendingMovies toEntity() {
    return TrendingMovies(
      title: title,
      id: id,
      backdropPath: backdropPath,
    );
  }
}