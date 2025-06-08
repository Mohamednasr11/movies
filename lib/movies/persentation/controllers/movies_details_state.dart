import 'package:equatable/equatable.dart';

import '../../../core/Utils/enums.dart';
import '../../domain/entities/movies_details.dart';
import '../../domain/entities/recommendations.dart';

class MoviesDetailsState extends Equatable {
  const MoviesDetailsState(
      {this.moviesDetails,
      this.recommendations = const [],
      this.recommendationsState = RequestState.loading,
        this.moviesDetailsState = RequestState.loading,
        this.recommendationsMessage = '',
        this.moviesDetailsMessage = '',

      });

  final MoviesDetails? moviesDetails;
  final RequestState moviesDetailsState;
  final String moviesDetailsMessage;
  final List<Recommendations> recommendations;
  final RequestState recommendationsState;
  final String recommendationsMessage;

  @override
  List<Object?> get props =>
      [moviesDetails,
        moviesDetailsState,
        moviesDetailsMessage,
        recommendations,
        recommendationsState,
        recommendationsMessage
      ];

  MoviesDetailsState copyWith({
    MoviesDetails? moviesDetails,
    RequestState? moviesDetailsState,
    String? moviesDetailsMessage,
    List<Recommendations>? recommendations,
    RequestState? recommendationsState,
    String? recommendationsMessage,
  }) {
    return MoviesDetailsState(
      moviesDetails: moviesDetails ?? this.moviesDetails,
      moviesDetailsState: moviesDetailsState ?? this.moviesDetailsState,
      moviesDetailsMessage: moviesDetailsMessage ?? this.moviesDetailsMessage,
      recommendations: recommendations?? this.recommendations,
      recommendationsState: recommendationsState ?? this.recommendationsState,
      recommendationsMessage: recommendationsMessage ?? this.recommendationsMessage,
    );
  }
}
