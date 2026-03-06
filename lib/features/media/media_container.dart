import 'package:flutter/material.dart';
//import 'package:flutter_application_practice/features/media/show_schedule.dart';
//import 'package:flutter_application_practice/features/media/show_schedule.dart';
import 'package:flutter_application_practice/features/media/web_view.dart';
//import 'media_slider.dart';

class MediaContainer extends StatelessWidget {
  const MediaContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: (MediaQuery.sizeOf(context).width-30) * 1.25,
      width: MediaQuery.sizeOf(context).width,
      padding: EdgeInsets.only(
          top: 5, left: 5, right: 5, bottom: 5),
      margin: EdgeInsets.only(
          top: 10, left: 15, right: 15, bottom: 15
        ),
      decoration: BoxDecoration(
        color: Color(0xFFFFFCED),
      ),
      child: AbsorbPointer(child: WebView(url: 'https://posterbooking.co.uk/view-screen/azgyp3t8'))
    );
  }
}