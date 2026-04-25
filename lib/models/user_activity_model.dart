import 'package:cloud_firestore/cloud_firestore.dart';

class UserActivityModel {
  final String id;
  final String userId;
  final String action; // visit_site, write_review, share_site, login
  final String? siteId;
  final int pointsEarned;
  final DateTime timestamp;

  UserActivityModel({
    required this.id,
    required this.userId,
    required this.action,
    this.siteId,
    this.pointsEarned = 0,
    required this.timestamp,
  });

  factory UserActivityModel.fromMap(Map<String, dynamic> map, String id) {
    return UserActivityModel(
      id: id,
      userId: map['userId'] ?? '',
      action: map['action'] ?? '',
      siteId: map['siteId'],
      pointsEarned: map['pointsEarned'] ?? 0,
      timestamp: map['timestamp'] != null 
          ? (map['timestamp'] as Timestamp).toDate() 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'action': action,
      'siteId': siteId,
      'pointsEarned': pointsEarned,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }
}
