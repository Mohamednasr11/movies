import 'package:dartz/dartz.dart';

import '../../../core/base_use_case/base_use_case.dart';
import '../../../core/error/failure.dart';
import '../entities/movie_now_playing.dart';
import '../repository/base_movies_repositiries.dart';

class GetTopRatedMoviesUseCase extends BaseUseCase<List<Movie>, NoParameters> {
  final BaseMoviesRepository _moviesRepository;

  GetTopRatedMoviesUseCase(this._moviesRepository);

  @override
  Future<Either<Failure, List<Movie>>> call(NoParameters parameters) async {
    return await _moviesRepository.getTopRatedMovies();
  }
}
