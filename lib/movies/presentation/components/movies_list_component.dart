import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/Utils/app_constants.dart';
import '../../../core/Utils/enums.dart';
import '../../../core/Utils/widgets.dart';
import '../../domain/entities/movie_now_playing.dart';
import '../controllers/movies_bloc.dart';
import '../controllers/movies_state.dart';

class MoviesListComponent extends StatefulWidget {
  final Function(int movieId)? onMovieTap;

  const MoviesListComponent({
    required this.onMovieTap,
    super.key,
  });

  @override
  State<MoviesListComponent> createState() => _MoviesListComponentState();
}

class _MoviesListComponentState extends State<MoviesListComponent> {
  final Set<int> _animatedItems = {};

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MoviesBloc, MoviesState>(
      buildWhen: (previous, current) =>
      previous.currentListState != current.currentListState ||
          previous.currentList != current.currentList ||
          previous.currentMessage != current.currentMessage,
      builder: (context, state) {
        final movies = state.currentList;

        switch (state.currentListState) {
          case RequestState.loading:
            return const Center(child: CircularProgressIndicator());

          case RequestState.loaded:
            if (movies.isEmpty) {
              return const Center(
                child: Text(
                  'No movies found',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              );
            }

            return ListView.builder(
              itemCount: movies.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final movie = movies[index];
                final alreadyAnimated = _animatedItems.contains(movie.id);

                final animatedCard = movieCard(
                  movie: movie,
                  onTap: () => widget.onMovieTap?.call(movie.id),
                );

                if (alreadyAnimated) return animatedCard;

                _animatedItems.add(movie.id);

                return animatedCard
                    .animate()
                    .fade(duration: 300.ms)
                    .slideY(begin: 0.2, end: 0, duration: 400.ms)
                    .scaleXY(begin: 0.95, end: 1.0, duration: 500.ms);
              },
            );

          case RequestState.error:
            return errorText(state.currentMessage);
        }
      },
    );
  }
}

Widget movieCard({
  required Movie movie,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Card(
      color: const Color(0xFF1E1E1E),
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(12.0)),
              child: CachedNetworkImage(
                width: 120.0,
                height: 140,
                fit: BoxFit.cover,
                imageUrl: AppConstants.getImageUrl(movie.backdropPath),
                placeholder: (context, url) => Shimmer.fromColors(
                  baseColor: Colors.grey[850]!,
                  highlightColor: Colors.grey[800]!,
                  child: Container(
                    height: 140.0,
                    width: 120.0,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
                errorWidget: (context, url, error) =>
                const Icon(Icons.error, color: Colors.white),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    movie.overview,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}