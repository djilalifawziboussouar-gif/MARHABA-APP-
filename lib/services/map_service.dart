import 'dart:math';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/site_touristique.dart';
import '../repositories/site_repository.dart';

class MapService {
  /// Returns all tourist sites from the local repository.
  List<SiteTouristique> getAllSites() {
    return SiteRepository.allSites;
  }

  /// Haversine formula – returns distance in km between two LatLng points.
  double calculateDistance(LatLng point1, LatLng point2) {
    const double earthRadius = 6371.0;
    final double dLat = _toRadians(point2.latitude - point1.latitude);
    final double dLon = _toRadians(point2.longitude - point1.longitude);
    final double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRadians(point1.latitude)) *
            cos(_toRadians(point2.latitude)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }

  double _toRadians(double degrees) => degrees * pi / 180;

  /// Parses a coordinate string that may contain trailing text like
  /// " (approximate)." and returns null if parsing fails.
  static double? parseCoord(String raw) {
    final cleaned = raw.trim().split(' ').first.replaceAll(',', '.');
    return double.tryParse(cleaned);
  }

  /// Returns the LatLng of a site, or null if the coordinates are invalid.
  LatLng? siteLatLng(SiteTouristique site) {
    final lat = parseCoord(site.latitude);
    final lon = parseCoord(site.longitude);
    if (lat == null || lon == null) return null;
    return LatLng(lat, lon);
  }

  /// Filters sites whose name, wilaya, or category contains [query]
  /// (case-insensitive).
  List<SiteTouristique> filterSitesBySearch(
      List<SiteTouristique> sites, String query) {
    if (query.isEmpty) return sites;
    final q = query.toLowerCase();
    return sites.where((s) {
      return s.name.toLowerCase().contains(q) ||
          s.wilaya.toLowerCase().contains(q) ||
          s.category.toLowerCase().contains(q);
    }).toList();
  }

  /// Filters sites by exact category match.  Passing "All" returns all sites.
  List<SiteTouristique> filterSitesByCategory(
      List<SiteTouristique> sites, String category) {
    if (category == 'All') return sites;
    return sites
        .where((s) => s.category.toLowerCase().contains(category.toLowerCase()))
        .toList();
  }

  /// Sorts sites by ascending distance from [center].
  /// Sites whose coordinates cannot be parsed are placed last.
  List<SiteTouristique> sortSitesByDistance(
      List<SiteTouristique> sites, LatLng center) {
    final copy = List<SiteTouristique>.from(sites);
    copy.sort((a, b) {
      final aLatLng = siteLatLng(a);
      final bLatLng = siteLatLng(b);
      if (aLatLng == null && bLatLng == null) return 0;
      if (aLatLng == null) return 1;
      if (bLatLng == null) return -1;
      final dA = calculateDistance(center, aLatLng);
      final dB = calculateDistance(center, bLatLng);
      return dA.compareTo(dB);
    });
    return copy;
  }

  /// Returns a representative LatLng for the named region of Algeria.
  LatLng getRegionCenter(String region) {
    switch (region) {
      case 'North':
        return const LatLng(36.7538, 3.0588);
      case 'South':
        return const LatLng(22.8333, 5.3333);
      case 'East':
        return const LatLng(36.3650, 6.6400);
      case 'West':
        return const LatLng(35.7042, -0.6514);
      default:
        return const LatLng(28.0339, 1.6596);
    }
  }

  /// Opens Google Maps directions from [origin] to [destination].
  Future<void> openMapsNavigation(LatLng origin, LatLng destination) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1'
      '&origin=${origin.latitude},${origin.longitude}'
      '&destination=${destination.latitude},${destination.longitude}'
      '&travelmode=driving',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
