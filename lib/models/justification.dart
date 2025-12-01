class Justification {
  int? id;
  String user;
  String reason;
  String? attachmentPath;
  String status;
  DateTime createdAt;

  Justification({
    this.id,
    required this.user,
    required this.reason,
    this.attachmentPath,
    this.status = 'pending',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
        'id': id,
        'user': user,
        'reason': reason,
        'attachmentPath': attachmentPath,
        'status': status,
        'createdAt': createdAt.toIso8601String(),
      };

  static Justification fromMap(Map<String, dynamic> m) => Justification(
        id: m['id'] as int?,
        user: m['user'] as String,
        reason: m['reason'] as String,
        attachmentPath: m['attachmentPath'] as String?,
        status: m['status'] as String,
        createdAt: DateTime.parse(m['createdAt'] as String),
      );
}
