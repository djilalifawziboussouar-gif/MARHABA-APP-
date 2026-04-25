import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String email;
  final String name;
  final int points;
  final List<String> favorites;
  final List<String> visitedSites;
  final DateTime joinDate;
  final bool isAdmin;
  final bool isBlocked;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.points = 0,
    this.favorites = const [],
    this.visitedSites = const [],
    required this.joinDate,
    this.isAdmin = false,
    this.isBlocked = false,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      id: id,
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      points: map['points'] ?? 0,
      favorites: List<String>.from(map['favorites'] ?? []),
      visitedSites: List<String>.from(map['visitedSites'] ?? []),
      joinDate: map['joinDate'] != null 
          ? (map['joinDate'] as Timestamp).toDate() 
          : DateTime.now(),
      isAdmin: map['isAdmin'] ?? false,
      isBlocked: map['isBlocked'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'points': points,
      'favorites': favorites,
      'visitedSites': visitedSites,
      'joinDate': Timestamp.fromDate(joinDate),
      'isAdmin': isAdmin,
      'isBlocked': isBlocked,
    };
  }
}
