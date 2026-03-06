class NotificationPayload {
  final String? type;
  final String? id;

  NotificationPayload({this.type, this.id});

  factory NotificationPayload.fromMap(Map<String, dynamic> data) {
    return NotificationPayload(type: data['type'], id: data['id']);
  }
}
