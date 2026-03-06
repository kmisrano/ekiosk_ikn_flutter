import 'package:flutter/material.dart';
import 'package:flutter_application_practice/features/transportation/header_container.dart';
import 'package:flutter_application_practice/features/transportation/route_container.dart';
//import 'package:flutter_application_practice/features/transportation/route_soon.dart';

class TransportContainer extends StatelessWidget {
  const TransportContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: MediaQuery.sizeOf(context).height * 0.218,
      width: MediaQuery.sizeOf(context).width,
      margin: EdgeInsets.only(
          top: 15, left: 15, right: 15, bottom: 5
        ),
      decoration: BoxDecoration(
        color: Color(0xFFFFFCED),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          HeaderContainer(),
          RouteContainer(),
        ],
      ),
    );
  }
}