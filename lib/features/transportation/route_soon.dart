
import 'package:flutter/material.dart';

class RouteSoon extends StatelessWidget {
  const RouteSoon({super.key});

  @override
  Widget build(BuildContext context) {

    @override
    double containerHeight= MediaQuery.sizeOf(context).height * 0.178;
    return Container(
      alignment: Alignment.center,
      height: containerHeight,
      margin: EdgeInsets.only(
          top: 0, left: 5, right: 5, bottom: 0
        ),
      decoration: BoxDecoration(
        color: Color(0xFFE1CFB7),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Coming Soon', 
            style: TextStyle(
              fontFamily: 'SutasomaDisplay',
              fontSize: 50,
              fontWeight: FontWeight.w600,
              color: Color(int.parse('0xFF724C25')),
          ),),
          Text(
            'Public Transport Information System', 
            style: TextStyle(
              fontFamily: 'SutasomaDisplay',
              fontSize: 50,
              fontWeight: FontWeight.w600,
              color: Color(int.parse('0xFF724C25')),
          ),)
        ], 
      )
    );
  }
}