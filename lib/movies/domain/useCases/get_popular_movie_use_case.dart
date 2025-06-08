import 'package:dartz/dartz.dart';
import 'package:movies/movies/domain/repository/base_movies_repositiries.dart';

import '../../../core/base_use_case/base_use_case.dart';
import '../../../core/error/failure.dart';
import '../entities/movie_now_playing.dart';

class GetPopularMoviesUseCase extends BaseUseCase<List<Movie>, NoParameters> {
  final BaseMoviesRepository _movieRepository;

  GetPopularMoviesUseCase(this._movieRepository);
@override
  Future<Either<Failure,List<Movie>>> call(NoParameters parameters) async {
    return await _movieRepository.getPopularMovies();
  }
}