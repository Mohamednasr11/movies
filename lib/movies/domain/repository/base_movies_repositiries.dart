import 'package:dartz/dartz.dart';

import 'package:movies/movies/domain/useCases/get_recommendations_movies.dart';

import '../../../core/error/failure.dart';
import '../entities/movie_now_playing.dart';
import '../entities/movies_details.dart';
import '../entities/recommendations.dart';
import '../entities/serach.dart';
import '../entities/trending_movies.dart';
import '../useCases/get_movies_details_use_case.dart';

abstract class BaseMoviesRepository {

  Future<Either<Failure,List<Movie>>>getNowPlayingMovies();

  Future<Either<Failure,List<Movie>>>getPopularMovies();

  Future<Either<Failure,List<Movie>>>getTopRatedMovies();
  Future<Either<Failure, MoviesDetails>> getMoviesDetails(MoviesDetailsParameters parameters);
  Future<Either<Failure, List<Recommendations>>> getRecommendationsMovies(RecommendationParameters parameters);
  Future<Either<Failure, List<TrendingMovies>>> getTrendingMovies();
  Future<Either<Failure, List<SearchMovies>>> getSearchMovies(String title);

}
