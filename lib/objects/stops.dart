class Stops {
  final String stopId;
  final String stopName;
  final double stopLat;
  final double stopLan;

  //constructor
  Stops({
    required this.stopId,
    required this.stopName,
    required this.stopLat,
    required this.stopLan,
  });
  //constructor from JSON
  factory Stops.fromJson(Map<String, dynamic> json) {
    return Stops(
      stopId: json['stop_id'],
      stopName: json['stop_name'],
      stopLat: json['stop_lat'],
      stopLan: json['stop_lon'],
    );
  }
  //methods
  Map<String, dynamic> toMap() {
    return {
      'stopId': stopId,
      'stopName': stopName,
      'stopLat': stopLat,
      'stopLan': stopLan,
    };
  }
}
