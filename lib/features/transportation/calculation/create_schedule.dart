
import 'package:flutter_application_practice/objects/frequencies.dart';
import 'package:flutter_application_practice/objects/schedules.dart';
import 'package:flutter_application_practice/objects/stop_times.dart';

List<Schedules> createSchedule(List<Frequencies> frequencies, List<StopTimes> stopTimes){
  List<Schedules> schedules = [];
  for (StopTimes time in stopTimes){
    DateTime start = time.arrivalTime;
    List<Frequencies> frequency = frequencies.where((freq)=>freq.tripId==time.tripId).toList(); 
    for (Frequencies freq in frequency){
      DateTime t = freq.startTime;
      while (t.isBefore(freq.endTime)){
        schedules.add(Schedules(tripId: time.tripId, stopId: time.stopId, time: start));
        start = start.add(Duration(seconds:freq.headwaySecs));
        t = t.add(Duration(seconds: freq.headwaySecs));
      }
    }
  }
  return schedules;
}
