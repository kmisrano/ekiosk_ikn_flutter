import 'package:flutter/material.dart';
import 'package:flutter_application_practice/features/transportation/calculation/create_schedule.dart';
import 'package:flutter_application_practice/objects/frequencies.dart';
import 'package:flutter_application_practice/objects/schedules.dart';
import 'package:flutter_application_practice/objects/stop_times.dart';
import 'package:intl/intl.dart';

class ShowSchedule extends StatefulWidget{
  const ShowSchedule({super.key});

  @override
  State<ShowSchedule> createState() => _ShowScheduleState();
}

class _ShowScheduleState extends State<ShowSchedule>{

  DateFormat format = DateFormat("HH:mm:ss");

  @override
  Widget build (BuildContext context){
    List<StopTimes> times = [];
    List<Frequencies> frequencies = [];
    times.add(StopTimes(
      tripId : 'B1E',
      arrivalTime : format.parse("06:07:15"),
      departureTime: format.parse("06:07:15"),
      stopId: 'H012',
      stopSequence: 6,
    ));
    times.add(StopTimes(
      tripId : 'B2',
      arrivalTime : format.parse("06:10:45"),
      departureTime: format.parse("06:10:45"),
      stopId: 'H012',
      stopSequence: 10,
    ));
    times.add(StopTimes(
      tripId : 'B2E',
      arrivalTime : format.parse("06:10:45"),
      departureTime: format.parse("06:10:45"),
      stopId: 'H012',
      stopSequence: 12,
    ));
    frequencies.add(Frequencies(
      tripId: 'B1E',
      startTime: format.parse("06:00:00"),
      endTime: format.parse("08:00:00"),
      headwaySecs: 300,      
    ));
    frequencies.add(Frequencies(
      tripId: 'B1E',
      startTime: format.parse("08:00:00"),
      endTime: format.parse("16:30:00"),
      headwaySecs: 600,      
    ));
    frequencies.add(Frequencies(
      tripId: 'B1E',
      startTime: format.parse("16:30:00"),
      endTime: format.parse("20:00:00"),
      headwaySecs: 300,      
    ));
    frequencies.add(Frequencies(
      tripId: 'B2',
      startTime: format.parse("06:00:00"),
      endTime: format.parse("08:00:00"),
      headwaySecs: 300,      
    ));
    frequencies.add(Frequencies(
      tripId: 'B2',
      startTime: format.parse("08:00:00"),
      endTime: format.parse("16:30:00"),
      headwaySecs: 600,      
    ));
    frequencies.add(Frequencies(
      tripId: 'B2',
      startTime: format.parse("16:30:00"),
      endTime: format.parse("20:00:00"),
      headwaySecs: 300,      
    ));
    frequencies.add(Frequencies(
      tripId: 'B2E',
      startTime: format.parse("06:00:00"),
      endTime: format.parse("08:00:00"),
      headwaySecs: 300,      
    ));
    frequencies.add(Frequencies(
      tripId: 'B2E',
      startTime: format.parse("08:00:00"),
      endTime: format.parse("16:30:00"),
      headwaySecs: 600,      
    ));
    frequencies.add(Frequencies(
      tripId: 'B2E',
      startTime: format.parse("16:30:00"),
      endTime: format.parse("20:00:00"),
      headwaySecs: 300,      
    ));
    List<Schedules> timeTable = createSchedule(frequencies, times);
    return (
      DataTable(
        columns: const [
          DataColumn(label: Text('Trip ID')),
          DataColumn(label: Text('Stop ID')),
          DataColumn(label: Text('Time')),
        ],
        rows: timeTable.map((schedule) => DataRow(
          cells: [
            DataCell(Text(schedule.tripId)),
            DataCell(Text(schedule.stopId)),
            DataCell(Text(DateFormat('HH:mm:ss').format(schedule.time))),
          ],
        )).toList(),
      )
    ); 
  }
}