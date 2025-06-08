import 'package:flutter/material.dart';

import 'movies_screen.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          child: const Text(
            'Go to Movies Screen',
            style: TextStyle(fontSize: 20),
          ),
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
              return const MoviesScreen();
            }));
          },
        ),
      ),
    );
  }
}
