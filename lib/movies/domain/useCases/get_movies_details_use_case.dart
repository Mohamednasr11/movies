import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../core/base_use_case/base_use_case.dart';
import '../../../core/error/failure.dart';
import '../entities/movies_details.dart';
import '../repository/base_movies_repositiries.dart';

class GetMoviesDetailsUseCase extends BaseUseCase<MoviesDetails, MoviesDetailsParameters> {
  final BaseMoviesRepository _moviesRepository;

  GetMoviesDetailsUseCase(this._moviesRepository);

  @override
  Future<Either<Failure, MoviesDetails>> call(MoviesDetailsParameters parameters) async {
    return await _moviesRepository.getMoviesDetails(parameters);
  }
}
class MoviesDetailsParameters extends Equatable  {
  final int movieId;

 const MoviesDetailsParameters({required this.movieId});

  @override
  List<Object?> get props => [movieId];

}