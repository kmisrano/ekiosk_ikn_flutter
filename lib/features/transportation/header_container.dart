import 'package:flutter/material.dart';
import 'package:flutter_application_practice/features/transportation/time_widget.dart';

class HeaderContainer extends StatelessWidget {
  const HeaderContainer({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.03,
      margin: EdgeInsets.only(
        top: 5, left: 5, right: 5, bottom: 5
      ),
      decoration: BoxDecoration(
        color: Color(0xFF5B3D1E),
      ),
      child: Row(
        children: [
          Container(
            width: MediaQuery.sizeOf(context).width * 0.22,
            decoration: BoxDecoration(
              color: Color(int.parse('0xFFEE2F24')),
              borderRadius: BorderRadius.circular(2.0),
            ),
            child: Center(
              child: Text(
                'Info Bus IKN',
                style: TextStyle(
                  color: Color(int.parse('0xFFFFFFFF')),
                  fontFamily: 'SutasomaText',
                  fontSize: 36,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(
            width: MediaQuery.sizeOf(context).width * 0.5,
            child: 
              Center(child: Text(
                'Halte Rusun ASN 3',style: TextStyle(
              fontFamily: 'SutasomaDisplay',
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: Color(0xFFFFFFFF),
              ),)),
          ),
          Spacer(),
          SizedBox(
            width: MediaQuery.sizeOf(context).width * 0.22,
            child: Row(children: [
              Spacer(), 
              SizedBox(width: MediaQuery.sizeOf(context).width *0.125, child:TimeWidget()),
            ],)
          ),
      ],
        
      )
    );
  }
}