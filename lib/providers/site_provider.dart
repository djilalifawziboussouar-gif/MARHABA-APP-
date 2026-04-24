// lib/providers/site_provider.dart
import 'package:flutter/foundation.dart';
import '../models/site_touristique.dart';
import '../repositories/site_repository.dart';

class SiteProvider extends ChangeNotifier {
  List<SiteTouristique> _sites = [];
  bool _isLoading = false;
  String? _error;

  List<SiteTouristique> get sites => _sites;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchSitesByWilaya(String wilayaId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _sites = await SiteRepository.fetchSitesByWilaya(wilayaId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchAllSites() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _sites = await SiteRepository.fetchAllSites();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Admin methods (Now local/mock)
  Future<void> addSite(SiteTouristique site) async {
    // In a local-only setup, you might just update the list in memory
    // or keep using Firestore if you want to persist admin changes.
    // For now, I'll keep it simple.
  }

  Future<void> updateSite(SiteTouristique site) async {
  }

  Future<void> deleteSite(String siteId) async {
  }
}
