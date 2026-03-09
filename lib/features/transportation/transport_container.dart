import 'package:flutter/material.dart';
import 'package:flutter_application_practice/features/transportation/header_container.dart';
import 'package:flutter_application_practice/features/transportation/route_container.dart';

class TransportContainer extends StatelessWidget {
  const TransportContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Container(
      alignment: Alignment.center,
      height: size.height * 0.218,
      width: size.width,
      margin: const EdgeInsets.fromLTRB(15, 15, 15, 5),
      decoration: const BoxDecoration(
        color: Color(0xFFFFFCED),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          HeaderContainer(),
          RouteContainer(),
        ],
      ),
    );
  }
}
