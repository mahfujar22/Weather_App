import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_project/ui/home_screen.dart';

void main(){
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
