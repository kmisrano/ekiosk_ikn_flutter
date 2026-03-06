import 'package:flutter/material.dart';
import 'package:flutter_application_practice/features/media/web_view.dart';

class WeatherContainer extends StatelessWidget {
  const WeatherContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: MediaQuery.sizeOf(context).width * 0.127,
      width: MediaQuery.sizeOf(context).width*1,
      margin: EdgeInsets.only(
          top: 5, left: 15, right: 15, bottom: 0
        ),
      padding: EdgeInsets.only(
          top: 5, left: 5, right: 5, bottom: 5),
      decoration: BoxDecoration(
        color: Color(0xFFFFFCED),
      ),
      child: WebView(url:'https://weather-forecast-ekiosk.netlify.app/'),
    );
  }
}