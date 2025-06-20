import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../core/base_use_case/base_use_case.dart';
import '../../../core/error/failure.dart';
import '../entities/trending_movies.dart';
import '../repository/base_movies_repositiries.dart';

class GetTrendingMoviesUseCase extends BaseUseCase<List<TrendingMovies>, NoParameters> {
  final BaseMoviesRepository _moviesRepository;

  GetTrendingMoviesUseCase(this._moviesRepository);

  @override
  Future<Either<Failure, List<TrendingMovies>>> call(
      NoParameters parameters) async {
    return await _moviesRepository.getTrendingMovies();
  }
}
class TrendingMoviesParameters extends Equatable {
  final int trendingMoviesId;
  const TrendingMoviesParameters(
      {required this.trendingMoviesId});

  @override
  List<Object?> get props => [trendingMoviesId];

}