import 'package:equatable/equatable.dart';

abstract class MoviesDetailsEvent extends Equatable {
  const MoviesDetailsEvent();


}
class GetMoviesDetailsEvent extends MoviesDetailsEvent {
  final int movieId;

  const GetMoviesDetailsEvent(this.movieId);
  @override
  List<Object?> get props => [movieId];

}
class GetMovieRecommendationEvent extends MoviesDetailsEvent {
  final int  movieId;

  const GetMovieRecommendationEvent(this.movieId);
  @override
  List<Object?> get props => [movieId];

}