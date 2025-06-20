import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../core/base_use_case/base_use_case.dart';
import '../../../core/error/failure.dart';
import '../entities/serach.dart';
import '../repository/base_movies_repositiries.dart';


class GetSearchMoviesUseCase extends BaseUseCase<List<SearchMovies>, SearchMoviesParameters> {
  final BaseMoviesRepository _moviesRepository;

  GetSearchMoviesUseCase(this._moviesRepository);

  @override
  Future<Either<Failure, List<SearchMovies>>> call(
      SearchMoviesParameters parameters) async {
    return await _moviesRepository.getSearchMovies(parameters.title);

  }
}
class SearchMoviesParameters extends Equatable {
  final String title;

  const SearchMoviesParameters({required this.title});

  @override
  List<Object?> get props => [title];
}
