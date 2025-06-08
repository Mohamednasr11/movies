import 'package:equatable/equatable.dart';
import 'package:movies/core/Utils/enums.dart';

import '../../domain/entities/movie_now_playing.dart';

class MoviesState extends Equatable {
  final List<Movie> nowPlayingMovies;
  final List<Movie> popularMovies;
  final List<Movie> topRatedMovies;

  final RequestState nowPlayingState;
  final RequestState popularMoviesState;
  final RequestState topRatedState;

  final String nowPlayingMessage;
  final String popularMoviesMessage;
  final String topRatedMessage;

  const MoviesState({
    this.nowPlayingMovies = const [],
    this.popularMovies = const [],
    this.topRatedMovies = const [],
    this.nowPlayingMessage = '',
    this.popularMoviesMessage = '',
    this.topRatedMessage = '',
    this.nowPlayingState = RequestState.loading,
    this.popularMoviesState = RequestState.loading,
    this.topRatedState = RequestState.loading,
  });

  MoviesState copyWith({
    List<Movie>? nowPlayingMovies,
    List<Movie>? popularMovies,
    List<Movie>? topRatedMovies,
    RequestState? nowPlayingState,
    RequestState? popularMoviesState,
    RequestState? topRatedState,
    String? nowPlayingMessage,
    String? popularMoviesMessage,
    String? topRatedMessage,
  }) {
    return MoviesState(
      nowPlayingMovies: nowPlayingMovies ?? this.nowPlayingMovies,
      popularMovies: popularMovies ?? this.popularMovies,
      topRatedMovies: topRatedMovies ?? this.topRatedMovies,
      nowPlayingState: nowPlayingState ?? this.nowPlayingState,
      popularMoviesState: popularMoviesState ?? this.popularMoviesState,
      topRatedState: topRatedState ?? this.topRatedState,
      nowPlayingMessage: nowPlayingMessage ?? this.nowPlayingMessage,
      popularMoviesMessage: popularMoviesMessage ?? this.popularMoviesMessage,
      topRatedMessage: topRatedMessage ?? this.topRatedMessage,
    );
  }

  @override
  List<Object?> get props => [
        nowPlayingMovies,
        popularMovies,
        topRatedMovies,

        nowPlayingState,
         popularMoviesState,
        topRatedState,

        nowPlayingMessage,
        popularMoviesMessage,
        topRatedMessage,
      ];
}
