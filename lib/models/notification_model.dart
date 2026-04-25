import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  final String id;
  final String title;
  final String message;
  final String type;
  final dynamic targetUsers; // Can be List<String> or "all"
  final DateTime? scheduledFor;
  final DateTime? sentAt;
  final String status; // pending/sent/failed

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.targetUsers,
    this.scheduledFor,
    this.sentAt,
    required this.status,
  });

  factory NotificationModel.fromMap(Map<String, dynamic> map, String id) {
    return NotificationModel(
      id: id,
      title: map['title'] ?? '',
      message: map['message'] ?? '',
      type: map['type'] ?? '',
      targetUsers: map['targetUsers'] ?? 'all',
      scheduledFor: map['scheduledFor'] != null 
          ? (map['scheduledFor'] as Timestamp).toDate() 
          : null,
      sentAt: map['sentAt'] != null 
          ? (map['sentAt'] as Timestamp).toDate() 
          : null,
      status: map['status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'message': message,
      'type': type,
      'targetUsers': targetUsers,
      'scheduledFor': scheduledFor != null ? Timestamp.fromDate(scheduledFor!) : null,
      'sentAt': sentAt != null ? Timestamp.fromDate(sentAt!) : null,
      'status': status,
    };
  }
}
