import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies/movies/presentation/controllers/movies_events.dart';
import '../../../core/services/services_locator.dart';
import '../components/movies_list_component.dart';
import '../controllers/movies_bloc.dart';
import 'movies_details_screen.dart';

class SeeMoreScreen extends StatelessWidget {
  final String title;
  final MoviesEvents event;

  const SeeMoreScreen({
    required this.title,
    required this.event,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      backgroundColor: Colors.black,
      body: BlocProvider(
        create: (_) => servicesLocator<MoviesBloc>()..add(event),
        child: MoviesListComponent(
          onMovieTap: (movieId) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MoviesDetailsScreen(id: movieId),
              ),
            );
          },
        ),
      ),
    );
  }
}
