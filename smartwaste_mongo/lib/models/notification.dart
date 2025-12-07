class MyNotification {
  final String id;
  final String userId;
  final String title;
  final String body;
  final bool isRead;
  final DateTime createdAt;

  MyNotification({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.isRead,
    required this.createdAt,
  });

  // Convert JSON from Node.js API to MyNotification
  factory MyNotification.fromJson(Map<String, dynamic> json) {
    return MyNotification(
      id: json['_id'],
      userId: json['userId'] ?? '',
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      isRead: json['isRead'] ?? false,
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  // Convert MyNotification to JSON for POST requests
  Map<String, dynamic> toJson() => {
    'userId': userId,
    'title': title,
    'body': body,
    'isRead': isRead,
    'createdAt': createdAt.toIso8601String(),
  };
}
