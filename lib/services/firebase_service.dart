import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/site_touristique.dart';

class FirebaseService {
  static User? get currentUser => FirebaseAuth.instance.currentUser;

  static Future<bool> isUserAdmin() async {
    User? user = currentUser;
    if (user == null) return false;

    try {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return data['isAdmin'] == true;
      }
    } catch (e) {
      debugPrint("Error checking admin status: $e");
    }
    return false;
  }

  // Reviews logic
  static Future<void> updateReviewStatus(String reviewId, String status) async {
    await FirebaseFirestore.instance.collection('reviews').doc(reviewId).update(
      {'status': status},
    );
  }

  // Sites (Stored locally, but methods kept for provider compatibility if needed)
  static Future<List<SiteTouristique>> fetchSitesByWilaya(
    String wilayaId,
  ) async {
    // This is now handled by SiteRepository locally,
    // but kept here to avoid breaking existing imports if any.
    return [];
  }

  static Future<List<SiteTouristique>> fetchAllSites() async {
    return [];
  }

  static Future<void> addSite(SiteTouristique site) async {
    await FirebaseFirestore.instance
        .collection('sites')
        .doc(site.id)
        .set(site.toMap());
  }

  static Future<void> updateSite(SiteTouristique site) async {
    await FirebaseFirestore.instance
        .collection('sites')
        .doc(site.id)
        .update(site.toMap());
  }

  static Future<void> deleteSite(String siteId) async {
    await FirebaseFirestore.instance.collection('sites').doc(siteId).delete();
  }
}
