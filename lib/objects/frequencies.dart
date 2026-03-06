class Frequencies {
  final String tripId;
  final DateTime startTime;
  final DateTime endTime;
  final int headwaySecs;

  //constructor
  Frequencies({
    required this.tripId,
    required this.startTime,
    required this.endTime,
    required this.headwaySecs,
  });

  //methods
  Map<String, dynamic> toMap() {  
    return {
      'tripId': tripId,
      'startTime': startTime,
      'endTime': endTime,
      'headwaySecs': headwaySecs,
    };
  }
  

}