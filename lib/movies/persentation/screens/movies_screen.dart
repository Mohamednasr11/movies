import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies/core/Utils/app_strings.dart';
import 'package:movies/core/services/services_locator.dart';
import 'package:movies/movies/persentation/controllers/movies_events.dart';
import '../components/now_playing_component.dart';
import '../components/popular_movies_component.dart';
import '../components/top_rated_component.dart';
import '../controllers/movies_bloc.dart';
class MoviesScreen extends StatelessWidget {
  const MoviesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print('Building MoviesScreen');
    return BlocProvider(
      create: (BuildContext context) =>servicesLocator<MoviesBloc>()
        ..add(const GetNowPlayingMoviesEvent())
        ..add(const GetPopularMoviesEvent())
        ..add(const GetTopRatedMoviesEvent()),
      child: Scaffold(
          body: SingleChildScrollView(
          key: const Key('movieScrollView'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const NowPlayingComponent(),
              Container(
                margin: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                     AppStrings.popular,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.15,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        /// TODO : NAVIGATION TO POPULAR SCREEN
                      },
                      child:  Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text(AppStrings.seeMore,style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.3,
                            ),),
                            const SizedBox(width: 5,),
                             const Icon(
                              Icons.arrow_forward_ios,
                              size: 16.0,
                              color: Colors.white,

                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const PopularMoviesComponent(),
              Container(
                margin: const EdgeInsets.fromLTRB(
                  16.0,
                  24.0,
                  16.0,
                  8.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppStrings.topRated,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.15,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        /// TODO : NAVIGATION TO Top Rated Movies Screen
                      },
                      child:  Padding(
                        padding:const  EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text(AppStrings.seeMore,style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.3,
                            ),),
                              const SizedBox(width: 5,),
                             const Icon(
                              Icons.arrow_forward_ios,
                              size: 16.0,
                               color: Colors.white,
                             )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const TopRatedMoviesComponent(),
              const SizedBox(height: 50.0),
            ],
          ),
        ),
      ),
    );
  }
}
