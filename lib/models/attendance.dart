class Attendance {
  int? id;
  String type;
  DateTime timestamp;
  double? lat;
  double? lng;
  String? note;

  Attendance({
    this.id,
    required this.type,
    required this.timestamp,
    this.lat,
    this.lng,
    this.note,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'type': type,
        'timestamp': timestamp.toIso8601String(),
        'lat': lat,
        'lng': lng,
        'note': note,
      };

  static Attendance fromMap(Map<String, dynamic> m) => Attendance(
        id: m['id'] as int?,
        type: m['type'] as String,
        timestamp: DateTime.parse(m['timestamp'] as String),
        lat: (m['lat'] as num?)?.toDouble(),
        lng: (m['lng'] as num?)?.toDouble(),
        note: m['note'] as String?,
      );
}
