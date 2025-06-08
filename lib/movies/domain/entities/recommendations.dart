import 'package:equatable/equatable.dart';

class Recommendations extends Equatable {
  final int movieIds;
  final String? backdropPath;

  const Recommendations({required this.movieIds, this.backdropPath});

  @override
  List<Object?> get props => [movieIds, backdropPath];
}