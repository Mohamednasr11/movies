import 'package:equatable/equatable.dart';
import 'package:movies/core/Utils/enums.dart';
import 'package:movies/movies/domain/entities/trending_movies.dart';
import '../../domain/entities/movie_now_playing.dart';
import '../../domain/entities/serach.dart';

class MoviesState extends Equatable {
  final List<Movie> nowPlayingMovies;
  final List<Movie> popularMovies;
  final List<Movie> topRatedMovies;
  final List<TrendingMovies> trendingMovies;
  final List<SearchMovies> searchMovies;
  final List<Movie> currentList;

  final RequestState nowPlayingState;
  final RequestState popularMoviesState;
  final RequestState topRatedState;
  final RequestState trendingMoviesState;
  final RequestState searchMoviesState;
  final RequestState currentListState;

  final String nowPlayingMessage;
  final String popularMoviesMessage;
  final String topRatedMessage;
  final String trendingMoviesMessage;
  final String searchMoviesMessage;
  final String currentMessage;

  const MoviesState({
    this.currentListState = RequestState.loading,
    this.currentMessage = '',
    this.currentList = const [],
    this.nowPlayingMovies = const [],
    this.popularMovies = const [],
    this.topRatedMovies = const [],
    this.trendingMovies = const [],
    this.searchMovies = const [],
    this.nowPlayingState = RequestState.loading,
    this.popularMoviesState = RequestState.loading,
    this.topRatedState = RequestState.loading,
    this.trendingMoviesState = RequestState.loading,
    this.searchMoviesState = RequestState.loading,
    this.nowPlayingMessage = '',
    this.popularMoviesMessage = '',
    this.topRatedMessage = '',
    this.trendingMoviesMessage = '',
    this.searchMoviesMessage = '',
  });

  MoviesState copyWith({
    RequestState? currentListState,
    String? currentMessage,
    List<Movie>? currentList,
    List<Movie>? nowPlayingMovies,
    List<Movie>? popularMovies,
    List<Movie>? topRatedMovies,
    List<SearchMovies>? searchMovies,
    List<TrendingMovies>? trendingMovies,
    RequestState? nowPlayingState,
    RequestState? popularMoviesState,
    RequestState? topRatedState,
    RequestState? trendingMoviesState,
    RequestState? searchMoviesState,
    String? nowPlayingMessage,
    String? popularMoviesMessage,
    String? topRatedMessage,
    String? trendingMoviesMessage,
    String? searchMoviesMessage,
  }) {
    return MoviesState(
      currentListState: currentListState ?? this.currentListState,
      currentMessage: currentMessage ?? this.currentMessage,
      currentList: currentList ?? this.currentList,
      nowPlayingMovies: nowPlayingMovies ?? this.nowPlayingMovies,
      popularMovies: popularMovies ?? this.popularMovies,
      topRatedMovies: topRatedMovies ?? this.topRatedMovies,
      trendingMovies: trendingMovies ?? this.trendingMovies,
      nowPlayingState: nowPlayingState ?? this.nowPlayingState,
      popularMoviesState: popularMoviesState ?? this.popularMoviesState,
      topRatedState: topRatedState ?? this.topRatedState,
      trendingMoviesState: trendingMoviesState ?? this.trendingMoviesState,
      nowPlayingMessage: nowPlayingMessage ?? this.nowPlayingMessage,
      popularMoviesMessage: popularMoviesMessage ?? this.popularMoviesMessage,
      topRatedMessage: topRatedMessage ?? this.topRatedMessage,
      trendingMoviesMessage: trendingMoviesMessage ?? this.trendingMoviesMessage,
      searchMovies: searchMovies ?? this.searchMovies,
      searchMoviesState: searchMoviesState ?? this.searchMoviesState,
      searchMoviesMessage: searchMoviesMessage ?? this.searchMoviesMessage,
    );
  }

  @override
  List<Object?> get props => [
    currentListState,
    currentMessage,
    currentList,
    nowPlayingMovies,
    popularMovies,
    topRatedMovies,
    trendingMovies,
    nowPlayingState,
    popularMoviesState,
    topRatedState,
    trendingMoviesState,
    nowPlayingMessage,
    popularMoviesMessage,
    topRatedMessage,
    trendingMoviesMessage,
    searchMovies,
    searchMoviesState,
    searchMoviesMessage,
  ];
}
