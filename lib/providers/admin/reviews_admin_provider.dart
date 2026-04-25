import 'package:flutter/material.dart';
import '../../models/review_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewsAdminProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<ReviewModel> _reviews = [];
  List<ReviewModel> get reviews => _reviews;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ReviewsAdminProvider() {
    _fetchReviews();
  }

  void _fetchReviews() {
    _firestore.collection('reviews')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snapshot) {
      _reviews = snapshot.docs.map((doc) => ReviewModel.fromMap(doc.data(), doc.id)).toList();
      notifyListeners();
    });
  }

  Future<void> updateReviewStatus(String reviewId, String status) async {
    await _firestore.collection('reviews').doc(reviewId).update({'status': status});
  }

  Future<void> updateReviewContent(String reviewId, String newComment) async {
    await _firestore.collection('reviews').doc(reviewId).update({'comment': newComment});
  }

  Future<void> deleteReview(String reviewId) async {
    await _firestore.collection('reviews').doc(reviewId).delete();
  }
}
