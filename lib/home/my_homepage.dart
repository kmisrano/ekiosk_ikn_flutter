import 'package:flutter/material.dart';

import '../features/media/media_container.dart';
import '../features/transportation/transport_container.dart';
import '../features/weather/weather_container.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color.fromARGB(255, 219, 183, 121),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TransportContainer(),
          WeatherContainer(),
          MediaContainer(),
        ],
      ),
    );
  }
}
