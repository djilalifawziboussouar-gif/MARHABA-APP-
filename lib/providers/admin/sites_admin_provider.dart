import 'package:flutter/material.dart';
import '../../services/firestore_service.dart';
import '../../models/site_touristique.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SitesAdminProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  
  List<SiteTouristique> _sites = [];
  List<SiteTouristique> get sites => _sites;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  SitesAdminProvider() {
    _fetchSites();
  }

  void _fetchSites() {
    _firestoreService.getCollection('sites').snapshots().listen((snapshot) {
      _sites = snapshot.docs.map((doc) => 
        SiteTouristique.fromMap({'id': doc.id, ...doc.data() as Map<String, dynamic>})
      ).toList();
      notifyListeners();
    });
  }

  Future<void> addSite(SiteTouristique site) async {
    _isLoading = true;
    notifyListeners();
    try {
      DocumentReference docRef = await FirebaseFirestore.instance.collection('sites').add(site.toMap());
      await docRef.update({'id': docRef.id});
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateSite(SiteTouristique site) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _firestoreService.updateDocument('sites', site.id, site.toMap());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteSite(String siteId) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _firestoreService.deleteDocument('sites', siteId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
