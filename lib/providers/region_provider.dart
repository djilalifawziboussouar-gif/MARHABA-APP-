import 'package:flutter/foundation.dart';
import '../models/region.dart';
import '../repositories/region_repository.dart';

class RegionProvider extends ChangeNotifier {
  List<Region> _regions = [];
  bool _isLoading = false;
  String? _error;

  List<Region> get regions => _regions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchRegions() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _regions = await RegionRepository.fetchRegions();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
