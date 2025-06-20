import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies/core/Utils/app_strings.dart';
import 'package:movies/core/Utils/dummy.dart';
import 'package:movies/core/services/services_locator.dart';
import 'package:movies/movies/presentation/components/trending_movies_component.dart';
import 'package:movies/movies/presentation/controllers/movies_events.dart';
import 'package:movies/movies/presentation/screens/see_more_screen.dart';
import '../components/now_playing_component.dart';
import '../components/popular_movies_component.dart';
import '../components/search_component.dart';
import '../components/top_rated_component.dart';
import '../controllers/movies_bloc.dart';

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) {
        final bloc = servicesLocator<MoviesBloc>();
        bloc.add(const GetNowPlayingMoviesEvent());
        bloc.add(const GetPopularMoviesEvent());
        bloc.add(const GetTopRatedMoviesEvent());
        bloc.add(const GetTrendingMoviesEvent());
        bloc.add(const GetSearchMoviesEvent(''));
        return bloc;
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SingleChildScrollView(
          key: const Key('movieScrollView'),
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 20.0),
                  const SearchComponent(),
                  const SizedBox(height: 40.0),
                  const NowPlayingComponent(),
                  const SizedBox(
                    height: 20,
                  ),
                  const TrendingMoviesComponent(),
                  _buildSectionTitleWithAction(
                    context,
                    AppStrings.popular,
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SeeMoreScreen(
                                    title: AppStrings.popular,
                                    event: GetPopularMoviesEvent(),
                                  )));
                    },
                  ),
                  const PopularMoviesComponent(),
                  _buildSectionTitleWithAction(context, AppStrings.topRated,
                      onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const SeeMoreScreen(
                                  title: AppStrings.topRated,
                                  event: GetTopRatedMoviesEvent(),
                                )));
                      }),
                  const TopRatedMoviesComponent(),
                  const SizedBox(height: 30.0),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitleWithAction(
    BuildContext context,
    String title, {
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
          InkWell(
            onTap: onTap,
            child: Row(
              children: [
                Text(
                  AppStrings.seeMore,
                  style: GoogleFonts.poppins(
                    color: Colors.blue,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(width: 5),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 14.0,
                  color: Colors.white70,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
