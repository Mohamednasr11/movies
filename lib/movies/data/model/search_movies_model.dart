import 'package:movies/movies/domain/entities/serach.dart';

class SearchMoviesModel extends SearchMovies{
  const SearchMoviesModel({
    required super.title,
    required super.backdropPath,
    required super.id,
    required super.overview,
  });

  factory SearchMoviesModel.fromJson(Map<String, dynamic> json) {
    return SearchMoviesModel(
      title: json['title'],
      backdropPath: json['backdrop_path'] ?? '/aEG09hZZEDZ23Y9WYI701W6Gwnb.jpg',
      id: json['id'],
      overview: json['overview'] ?? 'No overview available.',
    );
  }

  SearchMovies toEntity() {
    return SearchMovies(
      title: title,
      backdropPath: backdropPath,
      id: id,
      overview: overview,
    );
  }
}