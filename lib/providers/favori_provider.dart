import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/site_touristique.dart';

class FavoriProvider with ChangeNotifier {
  List<SiteTouristique> _favoriteSites = [];
  bool _isInitialized = false;

  List<SiteTouristique> get favoriteSites => _favoriteSites;
  bool get isInitialized => _isInitialized;

  FavoriProvider() {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? favoritesJson = prefs.getString('favorite_sites');
    if (favoritesJson != null) {
      final List<dynamic> decodedList = jsonDecode(favoritesJson);
      _favoriteSites = decodedList
          .map((item) => SiteTouristique.fromMap(item as Map<String, dynamic>))
          .toList();
    }
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedList = jsonEncode(
      _favoriteSites.map((site) => site.toMap()).toList(),
    );
    await prefs.setString('favorite_sites', encodedList);
  }

  bool isFavorited(String siteId) {
    return _favoriteSites.any((site) => site.id == siteId);
  }

  void toggleFavorite(SiteTouristique site) {
    final index = _favoriteSites.indexWhere((s) => s.id == site.id);
    if (index >= 0) {
      _favoriteSites.removeAt(index);
    } else {
      _favoriteSites.add(site);
    }
    _saveFavorites();
    notifyListeners();
  }

  void removeFavorite(String siteId) {
    _favoriteSites.removeWhere((site) => site.id == siteId);
    _saveFavorites();
    notifyListeners();
  }
}
