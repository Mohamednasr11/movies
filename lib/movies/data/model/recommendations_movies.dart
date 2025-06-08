import '../../domain/entities/recommendations.dart';

class RecommendationsMoviesModel extends Recommendations {

  const RecommendationsMoviesModel({
    required super.movieIds,
     super.backdropPath
  });

  factory RecommendationsMoviesModel.fromJson(Map<String, dynamic> json) {
    return RecommendationsMoviesModel(
      movieIds: json['id'],
      backdropPath: json['backdrop_path']?? '/aEG09hZZEDZ23Y9WYI701W6Gwnb.jpg',
    );
  }

  Recommendations toEntity() {
    return Recommendations(
      movieIds: movieIds,
      backdropPath: backdropPath,
    );
  }
}