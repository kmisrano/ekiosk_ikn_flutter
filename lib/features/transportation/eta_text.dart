import 'package:flutter/material.dart';

class EtaText extends StatefulWidget {
  const EtaText({super.key});

  @override
  State<EtaText> createState() => _EtaTextState();
} 

class _EtaTextState extends State<EtaText> {
  String eta = '';

  @override
  Widget build(BuildContext context) {
    return Text(
      eta,
      style: TextStyle(
        fontFamily: 'SutasomaText',
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Color(0xFF724C25),
      ),
    );
  }
}