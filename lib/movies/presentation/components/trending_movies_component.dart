
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:movies/core/Utils/enums.dart';
import 'package:movies/core/Utils/widgets.dart';
import 'package:movies/movies/presentation/controllers/movies_bloc.dart';
import 'package:movies/movies/presentation/controllers/movies_state.dart';
import '../../../core/Utils/app_constants.dart';
import '../screens/movies_details_screen.dart';

class TrendingMoviesComponent extends StatefulWidget {
  const TrendingMoviesComponent({super.key});

  @override
  State<TrendingMoviesComponent> createState() =>
      _TrendingMoviesComponentState();
}

class _TrendingMoviesComponentState extends State<TrendingMoviesComponent> with AutomaticKeepAliveClientMixin {  
  int _currentIndex = 0;
  CarouselController? _carouselController;

  @override
  void initState() {
    super.initState();
    _carouselController = CarouselController();
  }

  @override
  void dispose() {
    // Clean up resources
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<MoviesBloc, MoviesState>(
      buildWhen: (previous, current) =>
          previous.trendingMoviesState != current.trendingMoviesState,
      builder: (context, state) {
        switch (state.trendingMoviesState) {
          /// حالة التحميل
          case RequestState.loading:
            return loadingIndicator(150);

          /// حالة التحميل الناجح
          case RequestState.loaded:
            if (state.trendingMovies.isEmpty) {
              return const SizedBox.shrink();
            }
            return Column(
              children: [
                GestureDetector(
                  onTap: () {
                    // Navigate to the first trending movie details
                    if (state.trendingMovies.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MoviesDetailsScreen(
                            id: state.trendingMovies[_currentIndex].id,
                          ),
                        ),
                      );
                    }
                  },
                  child: CarouselSlider(
                    carouselController: _carouselController,
                    options: CarouselOptions(
                      height: 150,
                      autoPlay: true,
                      enlargeCenterPage: true,
                      viewportFraction: 0.9,
                      autoPlayInterval: const Duration(seconds: 4),
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                    items: state.trendingMovies.map((movie) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 8.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.transparent,
                              boxShadow: [
                                BoxShadow(
                                  color: isDark
                                      ? Colors.black.withOpacity(0.2)
                                      : Colors.grey.withOpacity(0.1),
                                  blurRadius: 8,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Center(
                                          child: Text(
                                            movie.title,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: isDark
                                                  ? Colors.white
                                                  : Colors.black,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                ClipRRect(
                                      borderRadius: const BorderRadius.only(
                                        topRight: Radius.circular(10),
                                        bottomRight: Radius.circular(10),
                                      ),
                                      child: CachedNetworkImage(
                                        width: 120,
                                        height: 150,
                                        fit: BoxFit.cover,
                                        imageUrl: AppConstants.getImageUrl(
                                            movie.backdropPath),
                                        placeholder: (context, url) => const Center(
                                            child: CircularProgressIndicator()),
                                        errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
                                      ),
                                    ),
                              ],
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: state.trendingMovies.asMap().entries.map((entry) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(right: 4.0),
                      width: _currentIndex == entry.key ? 20.0 : 8.0,
                      height: 4.0,
                      decoration: BoxDecoration(
                        color: _currentIndex == entry.key
                            ? Theme.of(context).primaryColor
                            : Colors.grey,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    );
                  }).toList(),
                ),
              ],
            );

          /// حالة الخطأ
          case RequestState.error:
            return errorText(state.trendingMoviesMessage);
        }
      },
    );
  }
}
