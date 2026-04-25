import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StatisticsProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  int totalUsers = 0;
  int totalSites = 0;
  int totalReviews = 0;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  StatisticsProvider() {
    fetchBasicStats();
  }

  Future<void> fetchBasicStats() async {
    _isLoading = true;
    notifyListeners();
    try {
      final usersAgg = await _firestore.collection('users').count().get();
      totalUsers = usersAgg.count ?? 0;

      final sitesAgg = await _firestore.collection('sites').count().get();
      totalSites = sitesAgg.count ?? 0;

      final reviewsAgg = await _firestore.collection('reviews').count().get();
      totalReviews = reviewsAgg.count ?? 0;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
