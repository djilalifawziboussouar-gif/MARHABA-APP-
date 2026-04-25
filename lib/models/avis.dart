import 'package:cloud_firestore/cloud_firestore.dart';

class Avis {
  final String id;
  final String siteId;
  final String userId;
  final String userName;
  final int rating;
  final String comment;
  final String status;
  final DateTime createdAt;

  Avis({
    required this.id,
    required this.siteId,
    required this.userId,
    required this.userName,
    required this.rating,
    required this.comment,
    this.status = 'pending',
    required this.createdAt,
  });

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} years ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} months ago';
    } else if (difference.inDays > 0) {
      return difference.inDays == 1 ? '1 day ago' : '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return difference.inHours == 1 ? '1 hour ago' : '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return difference.inMinutes == 1 ? '1 minute ago' : '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'siteId': siteId,
      'userId': userId,
      'userName': userName,
      'rating': rating,
      'comment': comment,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory Avis.fromMap(Map<String, dynamic> map, String documentId) {
    return Avis(
      id: documentId,
      siteId: map['siteId'] ?? '',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      rating: map['rating']?.toInt() ?? 1,
      comment: map['comment'] ?? '',
      status: map['status'] ?? 'pending',
      createdAt: map['createdAt'] != null
          ? (map['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }
}
