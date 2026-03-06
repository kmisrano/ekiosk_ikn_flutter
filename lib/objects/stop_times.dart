class StopTimes {
  final String tripId;
  final DateTime arrivalTime;
  final DateTime departureTime;
  final String stopId;
  final int stopSequence;

  //constructor
  StopTimes({
    required this.tripId,
    required this.arrivalTime,
    required this.departureTime,
    required this.stopId,
    required this.stopSequence,
  });
  //constructor from JSON
  factory StopTimes.fromJson(Map<String, dynamic> json) {
    return StopTimes(
      tripId: json['trip_id'],
      arrivalTime: json['arrival_time'],
      departureTime: json['departure_time'],
      stopId: json['stop_id'],
      stopSequence: json['stop_sequence'],
    );
  } 
  //methods
  Map<String, dynamic> toMap() {  
    return {
      'tripId': tripId,
      'arrivalTime': arrivalTime,
      'departureTime': departureTime,
      'stopId': stopId,
      'stopSequence': stopSequence,
    };
  }

}