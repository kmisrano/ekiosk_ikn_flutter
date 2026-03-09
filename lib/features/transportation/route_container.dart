import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_practice/core/app_constants.dart';
import 'package:flutter_application_practice/objects/package.dart';
import 'package:http/http.dart' as http;

import 'route_box.dart';

class RouteContainer extends StatefulWidget {
  const RouteContainer({super.key});

  @override
  State<RouteContainer> createState() => _RouteContainerState();
}

class _RouteContainerState extends State<RouteContainer> {
  static const _refreshInterval = Duration(seconds: 5);
  static const _requestTimeout = Duration(seconds: 10);

  Timer? _timer;
  List<Package> _packages = const [];

  @override
  void initState() {
    super.initState();
    unawaited(_fetchData());
    _timer = Timer.periodic(_refreshInterval, (_) => unawaited(_fetchData()));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _fetchData() async {
    try {
      final url = Uri.parse(
        '${AppConstants.apiBaseUrl}/getETA/${AppConstants.stopId}',
      );
      final response = await http.get(url).timeout(_requestTimeout);

      if (response.statusCode != 200) {
        debugPrint('Failed to load data: ${response.statusCode}');
        return;
      }

      if (response.body.trim().isEmpty || response.body.trim() == 'null') {
        if (!mounted) return;
        setState(() => _packages = const []);
        return;
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! List) {
        debugPrint('Unexpected response payload: ${response.body}');
        return;
      }

      final packages = decoded
          .whereType<Map<String, dynamic>>()
          .map(Package.fromJson)
          .toList(growable: false);

      if (!mounted) return;
      setState(() => _packages = packages);
    } catch (error) {
      debugPrint('ETA fetch error: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final containerHeight = size.height * 0.18;

    return Container(
      alignment: Alignment.center,
      height: containerHeight,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: const BoxDecoration(
        color: Color(0xFFE1CFB7),
      ),
      child: Column(
        children: [
          Container(
            height: size.height * 0.02,
            margin: const EdgeInsets.fromLTRB(5, 5, 5, 0),
            child: Row(
              children: [
                SizedBox(
                  width: size.width * 0.16,
                  child: const Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Text(
                      'Kode Bus',
                      style: TextStyle(
                        color: Color(0xFF5B3D1E),
                        fontFamily: 'SutasomaText',
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: size.width * 0.075,
                  child: const Center(
                    child: Text(
                      ' Rute',
                      style: TextStyle(
                        color: Color(0xFF5B3D1E),
                        fontFamily: 'SutasomaText',
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: size.width * 0.4,
                  child: const Center(
                    child: Text(
                      'Arah Rute',
                      style: TextStyle(
                        color: Color(0xFF5B3D1E),
                        fontFamily: 'SutasomaText',
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: size.width * 0.175,
                  child: const Center(
                    child: Text(
                      'Estimasi',
                      style: TextStyle(
                        color: Color(0xFF5B3D1E),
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
            height: containerHeight - size.height * 0.025,
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 5),
              itemCount: _packages.length,
              itemBuilder: (context, index) => RouteBox(package: _packages[index]),
            ),
          ),
        ],
      ),
    );
  }
}
