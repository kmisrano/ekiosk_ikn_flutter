class TransportRoutes {
  final String routeId;
  final String routeShortName;
  final String routeLongName;
  final String routeColor;
  final String routeTextColor;


  //constructor
  TransportRoutes({
    required this.routeId,
    required this.routeShortName,
    required this.routeLongName,
    required this.routeColor,
    required this.routeTextColor,
  });

  //constructor from JSON
  factory TransportRoutes.fromJson(Map<String, dynamic> json) {
    return TransportRoutes(
      routeId: json['route_id'],
      routeShortName: json['route_short_name'],
      routeLongName: json['route_long_name'],
      routeColor: json['route_color'],
      routeTextColor: json['route_text_color'],
    );
  }

  //methods
  Map<String, dynamic> toMap() {
    return {
      'routeId': routeId,
      'routeShortName': routeShortName,
      'routeLongName': routeLongName,
      'routeColor': routeColor,
      'routeTextColor': routeTextColor,
    };
  }
}