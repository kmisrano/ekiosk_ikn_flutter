

class Package {
  final String routeID;
  final int arrivalTime;
  final String routeShortName;
  final String routeLongName;
  final String vehicleID;
  final String routeColor;
  final String routeTextColor;

  //constructor
  Package({
    required this.routeID,
    required this.arrivalTime,
    required this.routeShortName,
    required this.routeLongName,
    required this.vehicleID,
    required this.routeColor,
    required this.routeTextColor,
  });

  factory Package.fromJson(Map<String, dynamic> json) {
    return Package(
      routeID: json['RouteID'],
      arrivalTime: json['ETA'],
      routeShortName: json['RouteShortName'],
      routeLongName: json['RouteLongName'],
      vehicleID: json['VehicleID'],
      routeColor: json['RouteColor'],
      routeTextColor: json['RouteTextColor'],
    );
  }

  //methods
  Map<String, dynamic> toMap() {
    return {
      'routeID': routeID,
      'arrivalTime': arrivalTime,
      'routeShortName': routeShortName,
      'routeLongName': routeShortName,
      'vehicleID': vehicleID,
      'routeColor': routeColor,
      'routeTextColor': routeTextColor,
    };
  }
}