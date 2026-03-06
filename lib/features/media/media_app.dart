import 'package:flutter/material.dart';
import 'package:flutter_application_practice/objects/media_item.dart';
import 'video_app.dart';

class MediaApp extends StatelessWidget {
  const MediaApp({super.key,required this.item});

  final MediaItem item;
  @override
  Widget build(BuildContext context) {
    if(item.mediaType == 'image'){
      return Image.network(item.mediaUrl);
    } else if(item.mediaType == 'video'){
      return VideoApp(videoUrl: item.mediaUrl);
    } else {
      return Text('Unsupported media type');
    }
  }
}