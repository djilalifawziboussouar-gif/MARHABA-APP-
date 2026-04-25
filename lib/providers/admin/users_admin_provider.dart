import 'package:flutter/material.dart';
import '../../models/user_model.dart';
import '../../models/user_activity_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UsersAdminProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<UserModel> _users = [];
  List<UserModel> get users => _users;
  
  List<UserActivityModel> _activities = [];
  List<UserActivityModel> get activities => _activities;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  UsersAdminProvider() {
    _fetchUsers();
  }

  void _fetchUsers() {
    _firestore.collection('users').snapshots().listen((snapshot) {
      _users = snapshot.docs.map((doc) => UserModel.fromMap(doc.data(), doc.id)).toList();
      notifyListeners();
    });
  }

  Future<void> blockUser(String userId, bool block) async {
    await _firestore.collection('users').doc(userId).update({'isBlocked': block});
  }

  Future<void> resetPoints(String userId) async {
    await _firestore.collection('users').doc(userId).update({'points': 0});
  }
  
  Future<void> deleteUser(String userId) async {
    await _firestore.collection('users').doc(userId).delete();
  }

  Future<void> fetchUserActivity(String userId) async {
    _isLoading = true;
    notifyListeners();
    try {
      final snapshot = await _firestore.collection('userActivity')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .get();
      _activities = snapshot.docs.map((doc) => UserActivityModel.fromMap(doc.data(), doc.id)).toList();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
