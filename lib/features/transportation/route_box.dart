import 'package:flutter/material.dart';
import 'package:flutter_application_practice/objects/package.dart';

class RouteBox extends StatelessWidget {
  const RouteBox({super.key, required this.package});

  final Package package;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final containerHeight = size.height * 0.0282;
    const fontSize = 36.0;
    const borderRadius = 8.0;

    final etaText = switch (package.arrivalTime) {
      0 => '<1 mnt',
      < 0 => 'Di Halte',
      _ => '${package.arrivalTime} mnt',
    };

    return Container(
      height: containerHeight,
      margin: const EdgeInsets.fromLTRB(5, 5, 5, 0),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCED),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            height: containerHeight,
            width: size.width * 0.16,
            child: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text(
                package.vehicleID,
                style: const TextStyle(
                  color: Color(0xFF5B3D1E),
                  fontFamily: 'SutasomaText',
                  fontSize: 34,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          Container(
            height: containerHeight,
            width: size.width * 0.07,
            decoration: BoxDecoration(
              color: Color(int.parse('0xFF${package.routeColor}')),
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            child: Center(
              child: Text(
                package.routeShortName,
                style: TextStyle(
                  color: Color(int.parse('0xFF${package.routeTextColor}')),
                  fontFamily: 'SutasomaText',
                  fontSize: fontSize,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          Text(
            '\t\t\t\t${package.routeLongName}',
            style: const TextStyle(
              fontFamily: 'SutasomaText',
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: Color(0xFF5B3D1E),
            ),
          ),
          const Spacer(),
          Container(
            height: containerHeight,
            width: size.width * 0.175,
            decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: Color(0xFF5B3D1E), width: 2.0)),
            ),
            child: Center(
              child: Text(
                etaText,
                style: const TextStyle(
                  color: Color(0xFF5B3D1E),
                  fontFamily: 'SutasomaText',
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
