import 'package:dartz/dartz.dart';
import 'package:movies/core/error/exceptions.dart';
import 'package:movies/core/error/failure.dart';
import 'package:movies/movies/domain/entities/movie_now_playing.dart';
import 'package:movies/movies/domain/entities/movies_details.dart';
import 'package:movies/movies/domain/entities/serach.dart';
import 'package:movies/movies/domain/repository/base_movies_repositiries.dart';
import 'package:movies/movies/domain/useCases/get_movies_details_use_case.dart';
import '../../domain/entities/recommendations.dart';
import '../../domain/entities/trending_movies.dart';
import '../../domain/useCases/get_recommendations_movies.dart';
import '../datasource/movies_remote_data_source.dart';

class MoviesRepository extends BaseMoviesRepository {
  final BaseRemoteDataSource baseRemoteDataSource;

  MoviesRepository(this.baseRemoteDataSource);

  @override
  Future<Either<Failure, List<Movie>>> getNowPlayingMovies() async {
    try {
      final result = await baseRemoteDataSource.getNowPlayingMovies();
      final movies = result.map((model) => model.toEntity()).toList();
      return Right(movies);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    } catch (e) {
      return const Left(ServerFailure('Unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, List<Movie>>> getPopularMovies() async {
    try {
      final result = await baseRemoteDataSource.getPopularMovies();
      final movies = result.map((model) => model.toEntity()).toList();
      return Right(movies);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    } catch (e) {
      return const Left(ServerFailure('Unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, List<Movie>>> getTopRatedMovies() async {
    try {
      final result = await baseRemoteDataSource.getTopRatedMovies();
      final movies = result.map((model) => model.toEntity()).toList();
      return Right(movies);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    } catch (e) {
      return const Left(ServerFailure('Unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, MoviesDetails>> getMoviesDetails(
      MoviesDetailsParameters parameters) async {
    try {
      final result = await baseRemoteDataSource.getMoviesDetails(parameters);
      final movieDetails = result.toEntity();
      return Right(movieDetails);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    } catch (e) {
      return const Left(ServerFailure('Unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, List<Recommendations>>> getRecommendationsMovies(
      RecommendationParameters parameters) async {
    try {
      final result =
          await baseRemoteDataSource.getRecommendationsMovies(parameters);
      final recommendations = result.map((model) => model.toEntity()).toList();
      return Right(recommendations);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    } catch (e) {
      return const Left(ServerFailure('Unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, List<TrendingMovies>>> getTrendingMovies() async {
    try {
      final result = await baseRemoteDataSource.getTrendingMovies();
      final trendingMovies = result.map((model) => model.toEntity()).toList();
      return Right(trendingMovies);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    } catch (e) {
      return const Left(ServerFailure('Unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, List<SearchMovies>>> getSearchMovies(title) async {
    try {
      final result = await baseRemoteDataSource.getSearchMovies(title);
      final searchMovies = result.map((model) => model.toEntity()).toList();
      return Right(searchMovies);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    } catch (e) {
      return const Left(ServerFailure('Unexpected error occurred'));
    }
  }

}
