import 'package:flutter/material.dart';
import 'package:flutter_application_practice/objects/package.dart';
import 'route_box.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class RouteContainer extends StatefulWidget {
  const RouteContainer({super.key});

  @override
  State<RouteContainer> createState() => _RouteContainerState();
}
class _RouteContainerState extends State<RouteContainer> {
  late Timer _timer;
  List<Package> _packages = [];
  List<Package> _data = [];

  @override
  void initState() {
    super.initState();
    _fetchData(); // Initial load

    // Refresh every 5 seconds
    _timer = Timer.periodic(Duration(seconds: 5), (timer) {
      _fetchData();
    });
  }

   @override
  void dispose() {
    _timer.cancel(); // This line uses _timer, so no warning
    super.dispose();
  }

  Future<void> _fetchData() async {
    final response = await http.get(Uri.parse('http://34.101.70.85:8080/getETA/H013'));
    _data = (jsonDecode(response.body) as List)
            .map((data) => Package.fromJson(data))
            .toList();  
    if (response.statusCode == 200) {
      setState(() {
        if (response.body=='null') {
          _packages = [];
          return;
        }
        _packages = _data;
        // _packages = jsonDecode(response.body);
      });
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    double containerHeight= MediaQuery.sizeOf(context).height * 0.18;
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
        children: [
          Container(
            height: MediaQuery.sizeOf(context).height * 0.02,
            margin: EdgeInsets.only(
              top: 5, left: 5, right: 5, bottom: 0
            ),
            child: Row(
              children: [
                Container(
                  width: MediaQuery.sizeOf(context).width * 0.16,
                  padding: EdgeInsets.only(left: 10),
                  child: Text(
                      'Kode Bus',
                      style: TextStyle(
                        color: Color(int.parse('0xFF5B3D1E')),
                        fontFamily: 'SutasomaText',
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                ),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width * 0.075,
                  child: Center(
                    child: Text(
                      ' Rute',
                      style: TextStyle(
                        color: Color(int.parse('0xFF5B3D1E')),
                        fontFamily: 'SutasomaText',
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width * 0.4,
                  child: Center(
                    child: Text(
                      'Arah Rute',
                      style: TextStyle(
                        color: Color(int.parse('0xFF5B3D1E')),
                        fontFamily: 'SutasomaText',
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                Spacer(),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width * 0.175,
                  child: Center(
                    child: Text(
                      'Estimasi',
                      style: TextStyle(
                        color: Color(int.parse('0xFF5B3D1E')),
                        fontFamily: 'SutasomaText',
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: containerHeight - MediaQuery.sizeOf(context).height * 0.025,
            child: ListView(
              padding: EdgeInsets.only( bottom: 5),
              shrinkWrap: true,
              children: _packages.map((package) => RouteBox(package: package)).toList(),
            ),
          ),
        ],
      )
      
      
    );
  }
}
