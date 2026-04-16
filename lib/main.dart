import 'package:flutter/material.dart';
import 'weather_screen.dart';
import 'package:google_fonts/google_fonts.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:  WeatherScreen(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        textTheme: GoogleFonts.michromaTextTheme(
          ThemeData.dark().textTheme
        ).apply(
          bodyColor: Colors.white,
          displayColor: Colors.white
        ),
         
        
        ),
      );
  }
}