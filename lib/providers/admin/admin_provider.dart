import 'package:flutter/material.dart';
import '../../services/admin_auth_service.dart';
import '../../models/points_config_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminProvider with ChangeNotifier {
  final AdminAuthService _authService = AdminAuthService();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  
  PointsConfigModel _pointsConfig = PointsConfigModel();
  PointsConfigModel get pointsConfig => _pointsConfig;

  AdminProvider() {
    _loadPointsConfig();
  }

  void _loadPointsConfig() {
    _firestore.collection('pointsConfig').doc('config').snapshots().listen((snapshot) {
      if (snapshot.exists && snapshot.data() != null) {
        _pointsConfig = PointsConfigModel.fromMap(snapshot.data()!);
        notifyListeners();
      }
    });
  }

  Future<void> updatePointsConfig(PointsConfigModel config) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _firestore.collection('pointsConfig').doc('config').set(config.toMap());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> loginAdmin(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _authService.signInAdmin(email, password);
      return null; // Success
    } catch (e) {
      return e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.signOut();
  }
}
