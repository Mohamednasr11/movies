import 'package:equatable/equatable.dart';

abstract class MoviesEvents extends Equatable {
  const MoviesEvents();

  @override
  List<Object?> get props =>[];
}
class   GetNowPlayingMoviesEvent extends MoviesEvents {
  const GetNowPlayingMoviesEvent();
}
class GetPopularMoviesEvent extends MoviesEvents {
  const GetPopularMoviesEvent();
}
class GetTopRatedMoviesEvent extends MoviesEvents {
  const GetTopRatedMoviesEvent();
}
class GetTrendingMoviesEvent extends MoviesEvents {
  const GetTrendingMoviesEvent();
}
class GetSearchMoviesEvent extends MoviesEvents {
  final String title;

  const GetSearchMoviesEvent(this.title);

  @override
  List<Object?> get props => [title];
}