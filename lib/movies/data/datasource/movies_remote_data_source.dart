import 'package:dio/dio.dart';
import 'package:movies/core/error/exceptions.dart';
import 'package:movies/movies/data/model/movies_model.dart';
import 'package:movies/movies/data/model/recommendations_movies.dart';
import 'package:movies/movies/data/model/trending.dart';
import '../../../core/Utils/app_constants.dart';
import '../../../core/network/error_message.dart';
import '../../domain/useCases/get_movies_details_use_case.dart';
import '../../domain/useCases/get_recommendations_movies.dart';
import '../model/movies_details_model.dart';
import '../model/search_movies_model.dart';

abstract class BaseRemoteDataSource {
  Future<List<MoviesModel>> getNowPlayingMovies();

  Future<List<MoviesModel>> getPopularMovies();

  Future<List<MoviesModel>> getTopRatedMovies();

  Future<MoviesDetailsModel> getMoviesDetails(
      MoviesDetailsParameters parameters);

  Future<List<RecommendationsMoviesModel>> getRecommendationsMovies(
      RecommendationParameters parameters);

  Future<List<TrendingMoviesModel>> getTrendingMovies();

  Future<List<SearchMoviesModel>> getSearchMovies(String title);
}

class MovieRemoteDataSource extends BaseRemoteDataSource {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.apiBaseUrl,
      queryParameters: {
        'api_key': AppConstants.apiKey,
      },
      headers: {
        'accept': 'application/json',
      },
    ),
  );

  Future<List<MoviesModel>> _getMovies(String path) async {
    final response = await _dio.get(path);

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data['results'];
      return data.map((movie) => MoviesModel.fromJson(movie)).toList();
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response.data),
      );
    }
  }

  @override
  Future<List<MoviesModel>> getNowPlayingMovies() =>
      _getMovies(AppConstants.nowPlayingMoviesPath);

  @override
  Future<List<MoviesModel>> getPopularMovies() =>
      _getMovies(AppConstants.popularMoviesPath);

  @override
  Future<List<MoviesModel>> getTopRatedMovies() =>
      _getMovies(AppConstants.topRatedMoviesPath);

  @override
  Future<MoviesDetailsModel> getMoviesDetails(
      MoviesDetailsParameters parameters) async {
    final response = await _dio.get(
      AppConstants.movieDetailsPath(parameters.movieId),
    );

    if (response.statusCode == 200) {
      return MoviesDetailsModel.fromJson(response.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response.data),
      );
    }
  }

  @override
  Future<List<RecommendationsMoviesModel>> getRecommendationsMovies(
      RecommendationParameters parameters) async {
    final response = await _dio.get(
      AppConstants.recommendationsMoviesPath(parameters.movieId),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data["results"];
      return data
          .map((recommendation) =>
          RecommendationsMoviesModel.fromJson(recommendation))
          .toList();
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response.data),
      );
    }
  }

  @override
  Future<List<TrendingMoviesModel>> getTrendingMovies() async {
    final response = await _dio.get(AppConstants.trendingMoviesPath);

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data['results'];
      return data
          .map((trending) => TrendingMoviesModel.fromJson(trending))
          .toList();
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response.data),
      );
    }
  }

  @override
  Future<List<SearchMoviesModel>> getSearchMovies(String title) async {
    final response = await _dio.get(
      AppConstants.searchMoviesPath(title),
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = response.data['results'];
      return data.map((search) => SearchMoviesModel.fromJson(search)).toList();
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response.data),
      );
    }
  }


}
