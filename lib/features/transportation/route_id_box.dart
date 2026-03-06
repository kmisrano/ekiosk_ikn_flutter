// import 'package:flutter/material.dart';
// import 'package:flutter_application_practice/main.dart';

// class RouteIDBox extends StatelessWidget {
//   const RouteIDBox({super.key, required this.route});

//   final TransportRoutes route;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: containerHeight,
//       width: MediaQuery.sizeOf(context).width * 0.075,
//       decoration: BoxDecoration(
//         color: Color(int.parse('0xFF${route.routeColor}')),
//         borderRadius: BorderRadius.circular(borderRadius),
//       ),
//       child: Center(
//         child: Text(
//           route.routeShortName,
//           style: TextStyle(
//             color: Color(int.parse('0xFF${route.routeTextColor}')),
//             fontFamily: 'SutasomaText',
//             fontSize: 48,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//       ),
//     );
//   }
// }