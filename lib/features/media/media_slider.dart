import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_practice/objects/media_item.dart';
import 'media_app.dart';

class MediaSlider extends StatefulWidget {
  const MediaSlider({super.key});

  @override
  State<MediaSlider> createState() => _MediaSliderState();
}

class _MediaSliderState extends State<MediaSlider> {

  @override
  Widget build(BuildContext context) {
    List<MediaItem> mediaItems = [
      MediaItem(
        mediaId: '1',
        mediaType: 'image',
        mediaUrl: 'https://posterbooking.co.uk/view-screen/pbwa15rt',
      ),
    ];
    return CarouselSlider(
      options: CarouselOptions(
        aspectRatio: 4/5,
        viewportFraction: 1.0,
        initialPage: 0,
        enableInfiniteScroll: true,
        reverse: false,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 15),
        autoPlayAnimationDuration: Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: true,
        scrollDirection: Axis.horizontal,
      ),
      items: 
        mediaItems.map((item) {
          return Builder(
            builder: (BuildContext context) {
              return MediaApp(item: item);
            },
          );
        }).toList(),
    );
  }
}