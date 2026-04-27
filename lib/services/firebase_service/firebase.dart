import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../../models/region.dart';
import '../../models/site_touristique.dart';
import '../../models/wilaya.dart';

class FirebaseService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  // --------------------- AUTH & ADMIN ---------------------
  static User? get currentUser => _auth.currentUser;

  static Future<bool> isUserAdmin() async {
    final user = currentUser;
    if (user == null) return false;
    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(user.uid).get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data() as Map<String, dynamic>;
        return data['role'] == 'admin';
      }
      return false;
    } catch (e) {
      debugPrint("Error checking admin status: $e");
      return false;
    }
  }

  // --------------------- REGIONS ---------------------
  static Future<List<Region>> fetchRegions() async {
    QuerySnapshot snapshot = await _firestore.collection('regions').get();
    return snapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return Region.fromJson({
        ...data,
        'id': doc.id,
      });
    }).toList();
  }

  static Future<void> addRegion(Region region) async {
    await _firestore.collection('regions').doc(region.id).set(region.toJson());
  }

  static Future<void> updateRegion(Region region) async {
    await _firestore.collection('regions').doc(region.id).update(region.toJson());
  }

  static Future<void> deleteRegion(String regionId) async {
    await _firestore.collection('regions').doc(regionId).delete();
  }

  // --------------------- WILAYAS ---------------------
  static Future<List<Wilaya>> fetchWilayasByRegion(String regionId) async {
    QuerySnapshot snapshot = await _firestore
        .collection('wilayas')
        .where('regionId', isEqualTo: regionId)
        .get();
    return snapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return Wilaya.fromJson({
        ...data,
        'id': doc.id,
      });
    }).toList();
  }

  static Future<List<Wilaya>> fetchAllWilayas() async {
    QuerySnapshot snapshot = await _firestore.collection('wilayas').get();
    return snapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return Wilaya.fromJson({
        ...data,
        'id': doc.id,
      });
    }).toList();
  }

  static Future<void> addWilaya(Wilaya wilaya) async {
    await _firestore.collection('wilayas').doc(wilaya.id).set(wilaya.toJson());
  }

  static Future<void> updateWilaya(Wilaya wilaya) async {
    await _firestore.collection('wilayas').doc(wilaya.id).update(wilaya.toJson());
  }

  static Future<void> deleteWilaya(String wilayaId) async {
    await _firestore.collection('wilayas').doc(wilayaId).delete();
  }

  // --------------------- SITES TOURISTIQUES ---------------------
  static Future<List<SiteTouristique>> fetchSitesByWilaya(String wilayaId) async {
    QuerySnapshot snapshot = await _firestore
        .collection('sites')
        .where('wilayaId', isEqualTo: wilayaId)
        .get();
    return snapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return SiteTouristique.fromMap({
        ...data,
        'id': doc.id,
      });
    }).toList();
  }

  static Future<List<SiteTouristique>> fetchAllSites() async {
    QuerySnapshot snapshot = await _firestore.collection('sites').get();
    return snapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return SiteTouristique.fromMap({
        ...data,
        'id': doc.id,
      });
    }).toList();
  }

  static Future<void> addSite(SiteTouristique site) async {
    await _firestore.collection('sites').doc(site.id).set(site.toMap());
  }

  static Future<void> updateSite(SiteTouristique site) async {
    await _firestore.collection('sites').doc(site.id).update(site.toMap());
  }

  static Future<void> deleteSite(String siteId) async {
    await _firestore.collection('sites').doc(siteId).delete();
  }

  // --------------------- FAVORITES ---------------------
  static Future<void> updateUserFavorites(String userId, List<String> siteIds) async {
    await _firestore.collection('users').doc(userId).set(
        {'favorites': siteIds},
        SetOptions(merge: true)
    );
  }

  static Future<List<String>> fetchUserFavorites(String userId) async {
    DocumentSnapshot doc = await _firestore.collection('users').doc(userId).get();
    if (doc.exists && doc.data() != null) {
      var data = doc.data() as Map<String, dynamic>;
      return List<String>.from(data['favorites'] ?? []);
    }
    return [];
  }

  // --------------------- REVIEWS ---------------------
  static Future<void> submitReview({
    required String siteId,
    required String userId,
    required String userName,
    required int rating,
    required String comment
  }) async {
    String reviewId = _firestore.collection('reviews').doc().id;
    await _firestore.collection('reviews').doc(reviewId).set({
      'id': reviewId,
      'siteId': siteId,
      'userId': userId,
      'userName': userName,
      'rating': rating,
      'comment': comment,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getSiteReviews(String siteId) {
    return _firestore
        .collection('reviews')
        .where('siteId', isEqualTo: siteId)
        .where('status', isEqualTo: 'approved')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  static Future<void> updateReviewStatus(String reviewId, String status) async {
    await _firestore.collection('reviews').doc(reviewId).update({'status': status});
  }
}
