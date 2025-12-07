class Schedule {
  final String id;
  final String zone;
  final String type;
  final String day;
  final String time;

  Schedule({
    required this.id,
    required this.zone,
    required this.type,
    required this.day,
    required this.time,
  });

  // Convert JSON from Node.js API to Schedule
  factory Schedule.fromJson(Map<String, dynamic> json) {
    return Schedule(
      id: json['_id'],
      zone: json['zone'] ?? '',
      type: json['type'] ?? '',
      day: json['day'] ?? '',
      time: json['time'] ?? '',
    );
  }

  // Convert Schedule to JSON for POST requests
  Map<String, dynamic> toJson() => {
    'zone': zone,
    'type': type,
    'day': day,
    'time': time,
  };
}
