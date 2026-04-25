import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/avis.dart';

class ReviewProvider extends ChangeNotifier {
  List<Avis> _reviews = [];
  bool _isLoading = false;
  String? _error;
  double _averageRating = 0.0;
  int _totalReviews = 0;

  List<Avis> get reviews => _reviews;
  bool get isLoading => _isLoading;
  String? get error => _error;
  double get averageRating => _averageRating;
  int get totalReviews => _totalReviews;

  Stream<List<Avis>> getSiteReviewsStream(String siteId) {
    // TEMPORARY FIX: Removed .orderBy('createdAt') to avoid the Index error.
    // To enable sorting again, you MUST click the link in the error message
    // appearing in your app or create a composite index in Firebase Console.
    return FirebaseFirestore.instance
        .collection('reviews')
        .where('siteId', isEqualTo: siteId)
        .snapshots()
        .map((snapshot) {
          final list = snapshot.docs.map((doc) {
            return Avis.fromMap(doc.data(), doc.id);
          }).toList();
          
          // Sort locally for now as a workaround
          list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return list;
        });
  }

  void updateReviewsFromSnapshot(List<Avis> latestReviews) {
    _reviews = latestReviews;
    _totalReviews = latestReviews.length;
    if (_totalReviews > 0) {
      double sum = 0;
      for (var review in latestReviews) {
        sum += review.rating;
      }
      _averageRating = sum / _totalReviews;
    } else {
      _averageRating = 0.0;
    }
  }

  Future<bool> submitReview({
    required String siteId,
    required String userId,
    required String userName,
    required int rating,
    required String comment,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final newReviewRef = FirebaseFirestore.instance.collection('reviews').doc();
      final newAvis = Avis(
        id: newReviewRef.id,
        siteId: siteId,
        userId: userId,
        userName: userName,
        rating: rating,
        comment: comment,
        status: 'approved',
        createdAt: DateTime.now(),
      );

      await newReviewRef.set(newAvis.toMap());

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> deleteReview(String reviewId) async {
    try {
      await FirebaseFirestore.instance.collection('reviews').doc(reviewId).delete();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> updateReviewComment(String reviewId, String newComment) async {
    try {
      await FirebaseFirestore.instance
          .collection('reviews')
          .doc(reviewId)
          .update({'comment': newComment});
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}
