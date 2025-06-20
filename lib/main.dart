import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies/core/Utils/app_strings.dart';
import 'package:movies/core/services/services_locator.dart';
import 'package:movies/movies/presentation/components/popular_movies_component.dart';
import 'package:movies/movies/presentation/screens/test_screen.dart';
import 'movies/presentation/components/top_rated_component.dart';
import 'movies/presentation/controllers/movies_bloc.dart';
import 'movies/presentation/controllers/movies_details_bloc.dart';

void main() {
  ServicesLocator.init(); // يتم تهيئة GetIt هنا
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
         BlocProvider(
          create: (context) => servicesLocator<MoviesBloc>(),
        ),
        BlocProvider(
          create: (context) => servicesLocator<MoviesDetailsBloc>(),
        ),
      ],
      child: MaterialApp(
        routes: {
          '/PopularMoviesComponent': (context) => const PopularMoviesComponent(),
          '/TopRatedMoviesComponent': (context) => const TopRatedMoviesComponent(),
          // other routes...
        },
        debugShowCheckedModeBanner: false,
        title: AppStrings.appName,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: const Color(0xFF1C1C1E),
        ),
        home:const TestScreen(),
      ),
    );
  }
}