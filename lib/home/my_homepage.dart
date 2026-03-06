import 'package:flutter/material.dart';
import '../features/transportation/transport_container.dart';
import '../features/weather/weather_container.dart';
import '../features/media/media_container.dart';
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 219, 183, 121),
      body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            const TransportContainer(),
            const WeatherContainer(),
            const MediaContainer(),
          ],
      )
    );
  }
}