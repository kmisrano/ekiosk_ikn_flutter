import 'package:flutter/material.dart';
import 'package:flutter_application_practice/core/app_constants.dart';
import 'package:flutter_application_practice/features/media/web_view.dart';

class MediaContainer extends StatelessWidget {
  const MediaContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      alignment: Alignment.center,
      height: (width - 30) * 1.25,
      width: width,
      padding: const EdgeInsets.all(5),
      margin: const EdgeInsets.fromLTRB(15, 10, 15, 15),
      decoration: const BoxDecoration(
        color: Color(0xFFFFFCED),
      ),
      child: const AbsorbPointer(
        child: WebView(url: AppConstants.mediaUrl),
      ),
    );
  }
}
