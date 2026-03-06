class Bus {
  final String busId;
  final String busLabel;
  String? currentRouteId; //nullable to allow for no assigned route
  String? currentStopId; //nullable to allow for no assigned stop
  double? latitude; //nullable to allow for no GPS data
  double? longitude; //nullable to allow for no GPS data 
  double? bearing; //nullable to allow for no bearing data
  DateTime? lastUpdated; //nullable to allow for no timestamp data
  String? occupancyStatus; //nullable to allow for no occupancy data
  double? speed; //nullable to allow for no speed data
  int? delay; //nullable to allow for no delay data 
  String? vehicleType; //nullable to allow for no vehicle type data
  String? wheelchairAccessible; //nullable to allow for no accessibility data
  String? tripId; //nullable to allow for no trip data
  String? serviceDate; //nullable to allow for no service date data
  String? directionId; //nullable to allow for no direction data
  String? nextStopId; //nullable to allow for no next stop data
  List<String>? activeAlerts; //nullable to allow for no active alerts
  List<String>? previousStopIds; //nullable to allow for no previous stops data
  List<String>? upcomingStopIds; //nullable to allow for no upcoming stops data
  List<String>? mediaItems; //nullable to allow for no media items data
  
  //constructor
  Bus({
    required this.busId,
    required this.busLabel,
  });

  //setters for optional fields
  void setCurrentRouteId(String routeId) {
    currentRouteId = routeId;
  }  
  void setCurrentStopId(String stopId) {
    currentStopId = stopId;
  }

}