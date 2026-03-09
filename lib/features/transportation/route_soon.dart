import 'package:flutter/material.dart';

class RouteSoon extends StatelessWidget {
  const RouteSoon({super.key});

  @override
  Widget build(BuildContext context) {
    final containerHeight = MediaQuery.sizeOf(context).height * 0.178;

    return Container(
      alignment: Alignment.center,
      height: containerHeight,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: const BoxDecoration(
        color: Color(0xFFE1CFB7),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Coming Soon',
            style: TextStyle(
              fontFamily: 'SutasomaDisplay',
              fontSize: 50,
              fontWeight: FontWeight.w600,
              color: Color(0xFF724C25),
            ),
          ),
          Text(
            'Public Transport Information System',
            style: TextStyle(
              fontFamily: 'SutasomaDisplay',
              fontSize: 50,
              fontWeight: FontWeight.w600,
              color: Color(0xFF724C25),
            ),
          ),
        ],
      ),
    );
  }
}
