class Package {
  final String routeID;
  final int arrivalTime;
  final String routeShortName;
  final String routeLongName;
  final String vehicleID;
  final String routeColor;
  final String routeTextColor;

  const Package({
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
      routeID: json['RouteID']?.toString() ?? '',
      arrivalTime: (json['ETA'] as num?)?.toInt() ?? 0,
      routeShortName: json['RouteShortName']?.toString() ?? '',
      routeLongName: json['RouteLongName']?.toString() ?? '',
      vehicleID: json['VehicleID']?.toString() ?? '',
      routeColor: json['RouteColor']?.toString() ?? '000000',
      routeTextColor: json['RouteTextColor']?.toString() ?? 'FFFFFF',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'routeID': routeID,
      'arrivalTime': arrivalTime,
      'routeShortName': routeShortName,
      'routeLongName': routeLongName,
      'vehicleID': vehicleID,
      'routeColor': routeColor,
      'routeTextColor': routeTextColor,
    };
  }
}
