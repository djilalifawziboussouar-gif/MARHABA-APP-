import 'package:flutter/foundation.dart';
import '../models/wilaya.dart';
import '../repositories/wilaya_repository.dart';

class WilayaProvider extends ChangeNotifier {
  List<Wilaya> _wilayas = [];
  bool _isLoading = false;
  String? _error;
  String? _currentRegionId;

  List<Wilaya> get wilayas => _wilayas;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get currentRegionId => _currentRegionId;

  Future<void> fetchWilayasByRegion(String regionId) async {
    _isLoading = true;
    _error = null;
    _currentRegionId = regionId;
    notifyListeners();

    try {
      _wilayas = await WilayaRepository.fetchWilayasByRegion(regionId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearWilayas() {
    _wilayas = [];
    _currentRegionId = null;
    notifyListeners();
  }
}
