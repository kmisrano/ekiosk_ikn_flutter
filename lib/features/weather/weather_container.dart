import 'package:flutter/material.dart';
import 'package:flutter_application_practice/core/app_constants.dart';
import 'package:flutter_application_practice/features/media/web_view.dart';

class WeatherContainer extends StatelessWidget {
  const WeatherContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      alignment: Alignment.center,
      height: width * 0.127,
      width: width,
      margin: const EdgeInsets.only(top: 5, left: 15, right: 15),
      padding: const EdgeInsets.all(5),
      decoration: const BoxDecoration(
        color: Color(0xFFFFFCED),
      ),
      child: const WebView(url: AppConstants.weatherUrl),
    );
  }
}
