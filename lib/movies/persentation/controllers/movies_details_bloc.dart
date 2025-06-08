import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies/movies/domain/useCases/get_movies_details_use_case.dart';
import 'package:movies/movies/domain/useCases/get_recommendations_movies.dart';

import '../../../core/Utils/enums.dart';
import 'movies_details_event.dart';
import 'movies_details_state.dart';

class MoviesDetailsBloc extends Bloc<MoviesDetailsEvent, MoviesDetailsState> {
  MoviesDetailsBloc(this.getMoviesDetailsUseCase, this.getRecommendationsMovies)
      :super(const MoviesDetailsState()) {
    on<GetMoviesDetailsEvent>(_getMoviesDetails);
    on<GetMovieRecommendationEvent>(_getMovieRecommendation);
  }

  final GetMoviesDetailsUseCase getMoviesDetailsUseCase;

  FutureOr<void> _getMoviesDetails(GetMoviesDetailsEvent event,
      Emitter<MoviesDetailsState> emit) async {
    final result = await getMoviesDetailsUseCase(
        MoviesDetailsParameters(movieId: event.movieId));
    result.fold(
          (failure) {
        emit(state.copyWith(
          moviesDetailsState: RequestState.error,
          moviesDetailsMessage: failure.message,
        ));
      },
          (moviesDetails) {
        emit(state.copyWith(
          moviesDetails: moviesDetails,
          moviesDetailsState: RequestState.loaded,
        ));
      },
    );
  }

  final GetRecommendationsMoviesUseCase getRecommendationsMovies;

  FutureOr<void> _getMovieRecommendation(GetMovieRecommendationEvent event,
      Emitter<MoviesDetailsState> emit,) async {
    final result = await getRecommendationsMovies(
      RecommendationParameters(movieId: event.movieId),
    );

    result.fold(
          (failure) {
        emit(state.copyWith(
          recommendationsState: RequestState.error,
          recommendationsMessage: failure.message,
        ));
      },
          (recommendations) {
        emit(state.copyWith(
          recommendations: recommendations,
          recommendationsState: RequestState.loaded,
        ));
      },
    );
  }
}