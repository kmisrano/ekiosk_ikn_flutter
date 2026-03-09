import 'package:flutter/material.dart';

class EtaText extends StatelessWidget {
  const EtaText({super.key, this.eta = ''});

  final String eta;

  @override
  Widget build(BuildContext context) {
    return Text(
      eta,
      style: const TextStyle(
        fontFamily: 'SutasomaText',
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Color(0xFF724C25),
      ),
    );
  }
}
