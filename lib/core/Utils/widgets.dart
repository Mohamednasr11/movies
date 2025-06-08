import 'package:flutter/material.dart';
/// Error text widget to display error messages
 Widget errorText(String message) {
  return Center(
    child: Text(
      message,
      style: const TextStyle(fontSize: 16.0, color: Colors.white),
    ),
  );
}
/// Loading indicator widget to show a circular progress indicator
Widget loadingIndicator(double height) {
  return  SizedBox(
    height: height,
    child: const Center(
      child: CircularProgressIndicator(),
    ),
  );
}
/// Fade-in widget to animate the appearance of child widgets
//   Widget fadeInWidget(){
//
//   }