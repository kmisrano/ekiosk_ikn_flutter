import 'package:flutter/material.dart';
import 'package:flutter_application_practice/features/transportation/time_widget.dart';

class HeaderContainer extends StatelessWidget {
  const HeaderContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Container(
      height: size.height * 0.03,
      margin: const EdgeInsets.fromLTRB(5, 5, 5, 5),
      decoration: const BoxDecoration(
        color: Color(0xFF5B3D1E),
      ),
      child: Row(
        children: [
          Container(
            width: size.width * 0.22,
            decoration: BoxDecoration(
              color: const Color(0xFFEE2F24),
              borderRadius: BorderRadius.circular(2.0),
            ),
            child: const Center(
              child: Text(
                'Info Bus IKN',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontFamily: 'SutasomaText',
                  fontSize: 36,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(
            width: size.width * 0.5,
            child: const Center(
              child: Text(
                'Halte Rusun ASN 3',
                style: TextStyle(
                  fontFamily: 'SutasomaDisplay',
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFFFFFFF),
                ),
              ),
            ),
          ),
          const Spacer(),
          SizedBox(
            width: size.width * 0.22,
            child: Row(
              children: [
                const Spacer(),
                SizedBox(width: size.width * 0.125, child: const TimeWidget()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
