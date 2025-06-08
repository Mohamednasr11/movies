import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movies/core/error/failure.dart';
import 'package:movies/movies/domain/entities/recommendations.dart';

import '../../../core/base_use_case/base_use_case.dart';
import '../repository/base_movies_repositiries.dart';

class GetRecommendationsMoviesUseCase
    extends BaseUseCase<List<Recommendations>, RecommendationParameters> {
  final BaseMoviesRepository _moviesRepository;

  GetRecommendationsMoviesUseCase(this._moviesRepository);

  @override
  Future<Either<Failure, List<Recommendations>>> call(
      RecommendationParameters parameters) async {
    return await _moviesRepository.getRecommendationsMovies(parameters);
  }
}

class RecommendationParameters extends Equatable {
  final int movieId;

  const RecommendationParameters({required this.movieId});

  @override
  List<Object?> get props => [movieId];
}