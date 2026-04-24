import '../models/region.dart';

class RegionRepository {
  static Future<List<Region>> fetchRegions() async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 500));

    return [
      Region(
        id: '1',
        name: 'North',
        imagePath: 'assets/images/north.jpg',
        description: 'Beautiful northern regions of Algeria',
      ),
      Region(
        id: '2',
        name: 'South',
        imagePath: 'assets/images/South.jpg',
        description: 'Vast southern desert landscapes',
      ),
      Region(
        id: '3',
        name: 'East',
        imagePath: 'assets/images/east.jpg',
        description: 'Eastern coastal and mountain areas',
      ),
      Region(
        id: '4',
        name: 'West',
        imagePath: 'assets/images/west.jpg',
        description: 'Western cultural heritage sites',
      ),
    ];
  }
}
