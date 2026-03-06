import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';

class TimeWidget extends StatefulWidget {
  const TimeWidget({super.key});

  @override
  State<TimeWidget> createState() => _TimeWidgetState();
}

class _TimeWidgetState extends State<TimeWidget> {
  late String _timeString;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timeString = _getCurrentTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timeString = _getCurrentTime();
      });
    });
  }

  
  String _getCurrentTime() {
    // Get current time in UTC
    final nowUtc = DateTime.now().toUtc();

    // Convert it to Asia/Makassar time (UTC+8)
    final makassarTime = nowUtc.add(const Duration(hours: 8));

    // Format the time (you can change to 'hh:mm:ss a' for 12-hour format)
    return DateFormat('HH:mm:ss').format(makassarTime);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _timeString,
      style: const TextStyle(
        fontFamily: 'SutasomaText',
        fontSize: 30,
        fontWeight: FontWeight.w600,
        color: Color(0xFFFFFFFF),
      ),
    );
  }
}