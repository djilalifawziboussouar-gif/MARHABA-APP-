import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {
  final String id;
  final String siteId;
  final String userId;
  final String userName;
  final String? userEmail;
  final double rating;
  final String comment;
  final int likes;
  final List<String> likedBy;
  final String? parentId;
  final String status; // pending/approved/rejected
  final DateTime createdAt;
  final DateTime updatedAt;
  final int? reportsCount;

  ReviewModel({
    required this.id,
    required this.siteId,
    required this.userId,
    required this.userName,
    this.userEmail,
    required this.rating,
    required this.comment,
    this.likes = 0,
    this.likedBy = const [],
    this.parentId,
    this.status = 'approved',
    required this.createdAt,
    required this.updatedAt,
    this.reportsCount,
  });

  factory ReviewModel.fromMap(Map<String, dynamic> map, String id) {
    return ReviewModel(
      id: id,
      siteId: map['siteId'] ?? '',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      userEmail: map['userEmail'],
      rating: (map['rating'] ?? 0.0).toDouble(),
      comment: map['comment'] ?? '',
      likes: map['likes'] ?? 0,
      likedBy: List<String>.from(map['likedBy'] ?? []),
      parentId: map['parentId'],
      status: map['status'] ?? 'approved',
      createdAt: map['createdAt'] != null 
          ? (map['createdAt'] as Timestamp).toDate() 
          : DateTime.now(),
      updatedAt: map['updatedAt'] != null 
          ? (map['updatedAt'] as Timestamp).toDate() 
          : DateTime.now(),
      reportsCount: map['reportsCount'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'siteId': siteId,
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'rating': rating,
      'comment': comment,
      'likes': likes,
      'likedBy': likedBy,
      'parentId': parentId,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'reportsCount': reportsCount,
    };
  }
}
