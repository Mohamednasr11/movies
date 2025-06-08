import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies/movies/domain/useCases/get_now_playing_movie_use_case.dart';

import '../../../core/Utils/enums.dart';
import '../../../core/base_use_case/base_use_case.dart';
import '../../domain/useCases/get_popular_movie_use_case.dart';
import '../../domain/useCases/get_top_rated_movies_use_case.dart';
import 'movies_events.dart';
import 'movies_state.dart';
class MoviesBloc extends Bloc<MoviesEvents, MoviesState> {
  final GetNowPlayingMovieUseCase getNowPlayingMovieUseCase;
  final GetPopularMoviesUseCase getPopularMoviesUseCase;
  final GetTopRatedMoviesUseCase getTopRatedMoviesUseCase;

  MoviesBloc(
      this.getNowPlayingMovieUseCase,
      this.getPopularMoviesUseCase,
      this.getTopRatedMoviesUseCase,
      ) : super(const MoviesState()) {
    // ▶️ Now Playing
    on<GetNowPlayingMoviesEvent>(_getNowPlayingMovies);

    // ⭐ Popular
    on<GetPopularMoviesEvent>(_getPopularMovies);

    // 🔝 Top Rated
    on<GetTopRatedMoviesEvent>(_getTopRatedMovies);
  }

  Future<void> _getNowPlayingMovies(
      GetNowPlayingMoviesEvent event, Emitter<MoviesState> emit) async {
    emit(state.copyWith(nowPlayingState: RequestState.loading));
    final result = await getNowPlayingMovieUseCase(const NoParameters());
    result.fold(
          (failure) {
        emit(state.copyWith(
          nowPlayingState: RequestState.error,
          nowPlayingMessage: failure.message,
        ));
      },
          (movies) {
        emit(state.copyWith(
          nowPlayingMovies: movies,
          nowPlayingState: RequestState.loaded,
        ));
      },
    );
  }

  Future<void> _getPopularMovies(
      GetPopularMoviesEvent event, Emitter<MoviesState> emit) async {
    emit(state.copyWith(popularMoviesState: RequestState.loading));
    final result = await getPopularMoviesUseCase( const NoParameters());
    result.fold(
          (failure) {
        emit(state.copyWith(
          popularMoviesState: RequestState.error,
          popularMoviesMessage: failure.message,
        ));
      },
          (movies) {
        emit(state.copyWith(
          popularMovies: movies,
          popularMoviesState: RequestState.loaded,
        ));
      },
    );
  }

  Future<void> _getTopRatedMovies(
      GetTopRatedMoviesEvent event, Emitter<MoviesState> emit) async {
    emit(state.copyWith(topRatedState: RequestState.loading));
    final result = await getTopRatedMoviesUseCase(const NoParameters());
    result.fold(
          (failure) {
        emit(state.copyWith(
          topRatedState: RequestState.error,
          topRatedMessage: failure.message,
        ));
      },
          (movies) {
        emit(state.copyWith(
          topRatedMovies: movies,
          topRatedState: RequestState.loaded,
        ));
      },
    );
  }
}
