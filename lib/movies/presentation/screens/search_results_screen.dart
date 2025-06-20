import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/Utils/enums.dart';
import '../../../core/Utils/app_constants.dart';
import '../../../core/Utils/widgets.dart';
import '../controllers/movies_bloc.dart';
import '../controllers/movies_events.dart';
import '../controllers/movies_state.dart';
import 'movies_details_screen.dart';

class SearchMoviesResult extends StatefulWidget {
  final String query;

  const SearchMoviesResult({super.key, required this.query});

  @override
  State<SearchMoviesResult> createState() => _SearchMoviesResultState();
}

class _SearchMoviesResultState extends State<SearchMoviesResult> {
  @override
  void initState() {
    super.initState();
    // Trigger search when screen is initialized
    context.read<MoviesBloc>().add(GetSearchMoviesEvent(widget.query));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<MoviesBloc, MoviesState>(
        buildWhen: (previous, current) =>
            previous.searchMoviesState != current.searchMoviesState,
        builder: (context, state) {
          switch (state.searchMoviesState) {
            /// Loading state
            case RequestState.loading:
              return Center(child: loadingIndicator(170.0));
            /// Loaded state
            case RequestState.loaded:
              if (state.searchMovies.isEmpty) {
                return const Center(
                  child: Text(
                    'No results found',
                    style: TextStyle(fontSize: 18.0),
                  ),
                );
              }
              return FadeIn(
                duration: const Duration(milliseconds: 500),
                child: ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: state.searchMovies.length,
                  itemBuilder: (context, index) {
                    final movie = state.searchMovies[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16.0),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  MoviesDetailsScreen(id: movie.id),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: CachedNetworkImage(
                                  width: 80.0,
                                  height: 120.0,
                                  fit: BoxFit.cover,
                                  imageUrl: AppConstants.getImageUrl(
                                      movie.backdropPath),
                                  placeholder: (context, url) =>
                                      Shimmer.fromColors(
                                    baseColor: Colors.grey[850]!,
                                    highlightColor: Colors.grey[800]!,
                                    child: Container(
                                      height: 120.0,
                                      width: 80.0,
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            color:
                                                Colors.black.withOpacity(0.2),
                                            blurRadius: 10.0,
                                            offset: const Offset(0, 5),
                                          ),
                                        ],
                                        color: Colors.black,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      const Icon(Icons.error),
                                ),
                              ),
                              const SizedBox(width: 16.0),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      movie.title,
                                      style: const TextStyle(
                                        fontSize: 18.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4.0),
                                    Text(
                                      movie.overview,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 12.0),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            /// Error state
            case RequestState.error:
              return Center(child: errorText(state.searchMoviesMessage));
          }
        },
      ),
    );
  }
}
