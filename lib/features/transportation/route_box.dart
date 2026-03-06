import 'package:flutter/material.dart';
import 'package:flutter_application_practice/objects/package.dart';

class RouteBox extends StatefulWidget {
  const RouteBox({super.key, required this.package});

  final Package package;

  @override
  State<RouteBox> createState() => _RouteBoxState();
}

class _RouteBoxState extends State<RouteBox> {

  @override
  Widget build(BuildContext context) {
    double containerHeight = MediaQuery.sizeOf(context).height * 0.0282;
    double containerWidth = MediaQuery.sizeOf(context).width * 0.95;
    double fontsize = 36;
    double borderRadius = 8.0;
    String etatext = "";
    if (widget.package.arrivalTime==0) {etatext= '<1 mnt';
    } else if (widget.package.arrivalTime<0){
      etatext='Di Halte';
    } else{etatext='${widget.package.arrivalTime} mnt';}
    return Container(
      height: containerHeight,
      width: containerWidth,
      margin: EdgeInsets.only(
          top: 5, left: 5, right: 5, bottom: 0
        ),
      decoration: BoxDecoration(
        color: Color(int.parse('0xFFFFFCED')),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [         
          Container(
            height: containerHeight,
            width: MediaQuery.sizeOf(context).width * 0.16,
            margin: EdgeInsets.only(left: 10),
            child:  Text(
                widget.package.vehicleID,
                style: TextStyle(
                  color: Color(int.parse('0xFF5B3D1E')),
                  fontFamily: 'SutasomaText',
                  fontSize: 34,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ),
          Container(
            height: containerHeight,
            width: MediaQuery.sizeOf(context).width * 0.07,
            decoration: BoxDecoration(
              color: Color(int.parse('0xFF${widget.package.routeColor}')),
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            child: Center(
              child: Text(
                widget.package.routeShortName,
                style: TextStyle(
                  color: Color(int.parse('0xFF${widget.package.routeTextColor}')),
                  fontFamily: 'SutasomaText',
                  fontSize: fontsize,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          Text('\t\t\t\t${widget.package.routeLongName}', style: TextStyle(
            fontFamily: 'SutasomaText',
            fontSize: fontsize,
            fontWeight: FontWeight.w600,
            color: Color(int.parse('0xFF5B3D1E')),
          ),),
          Spacer(), 
          Container(
            height: containerHeight,
            width: MediaQuery.sizeOf(context).width * 0.175,
            decoration: BoxDecoration(
              border: Border(left: BorderSide(
                color: Color(int.parse('0xFF5B3D1E')),
                width: 2.0,
              ))
            ),
            child: Center(
              child: Text(etatext,
                style: TextStyle(
                  color: Color(int.parse('0xFF5B3D1E')),
                  fontFamily: 'SutasomaText',
                  fontSize: fontsize,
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