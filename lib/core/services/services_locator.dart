import 'package:get_it/get_it.dart';

import '../../movies/data/datasource/movies_remote_data_source.dart';
import '../../movies/data/repository/movies_repositry.dart';
import '../../movies/domain/repository/base_movies_repositiries.dart';
import '../../movies/domain/useCases/get_movies_details_use_case.dart';
import '../../movies/domain/useCases/get_now_playing_movie_use_case.dart';
import '../../movies/domain/useCases/get_popular_movie_use_case.dart';
import '../../movies/domain/useCases/get_recommendations_movies.dart';
import '../../movies/domain/useCases/get_top_rated_movies_use_case.dart';
import '../../movies/persentation/controllers/movies_bloc.dart';
import '../../movies/persentation/controllers/movies_details_bloc.dart';
import '../../movies/persentation/controllers/movies_events.dart';

final servicesLocator =GetIt.instance;
class ServicesLocator {
  static void init() {
    // Register your services, repositories, and other dependencies here
    /// DATA SOURCE
     servicesLocator.registerLazySingleton<BaseRemoteDataSource>(() => MovieRemoteDataSource());
    /// REPOSITORY
     servicesLocator.registerLazySingleton<BaseMoviesRepository>(() => MoviesRepository(servicesLocator()));
     /// USE CASES
     servicesLocator.registerLazySingleton(() => GetNowPlayingMovieUseCase(servicesLocator()));
      servicesLocator.registerLazySingleton(() => GetPopularMoviesUseCase(servicesLocator()));
      servicesLocator.registerLazySingleton(() => GetTopRatedMoviesUseCase(servicesLocator()));
      servicesLocator.registerLazySingleton(() => GetMoviesDetailsUseCase(servicesLocator()));
      servicesLocator.registerLazySingleton(() => GetRecommendationsMoviesUseCase(servicesLocator()));

       /// MOVIES EVENTS
       servicesLocator.registerFactory(() => const GetNowPlayingMoviesEvent());
       servicesLocator.registerFactory(() => const GetPopularMoviesEvent());
       servicesLocator.registerFactory(() => const GetTopRatedMoviesEvent());
     /// MOVIES BLOC
       servicesLocator.registerFactory(() => MoviesBloc(servicesLocator(), servicesLocator(), servicesLocator()));
       servicesLocator.registerFactory(() => MoviesDetailsBloc(servicesLocator(), servicesLocator()));


  }
}