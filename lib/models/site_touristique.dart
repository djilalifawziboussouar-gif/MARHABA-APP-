class SiteTouristique {
  final String id;
  final String name;
  final String wilayaId;
  final String imagePath;
  final List<String> images;
  final double rating;
  final int reviewsCount;
  final int points;
  final String wilaya;
  final String region;
  final String price;
  final String longitude;
  final String latitude;
  final String category;
  final int requiredPoints;
  final bool isSecret;
  final String yearOfCreation;
  final String description;
  final String architecture;
  final String whyVisit;

  SiteTouristique({
    required this.id,
    required this.name,
    required this.wilayaId,
    required this.imagePath,
    required this.images,
    required this.rating,
    required this.reviewsCount,
    required this.points,
    required this.wilaya,
    required this.region,
    required this.price,
    required this.longitude,
    required this.latitude,
    required this.category,
    required this.requiredPoints,
    required this.isSecret,
    required this.yearOfCreation,
    required this.description,
    required this.architecture,
    required this.whyVisit,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'wilayaId': wilayaId,
      'imagePath': imagePath,
      'images': images,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'points': points,
      'wilaya': wilaya,
      'region': region,
      'price': price,
      'longitude': longitude,
      'latitude': latitude,
      'category': category,
      'requiredPoints': requiredPoints,
      'isSecret': isSecret,
      'yearOfCreation': yearOfCreation,
      'description': description,
      'architecture': architecture,
      'whyVisit': whyVisit,
    };
  }

  factory SiteTouristique.fromMap(Map<String, dynamic> map) {
    return SiteTouristique(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      wilayaId: map['wilayaId'] ?? '',
      imagePath: map['imagePath'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      rating: (map['rating'] ?? 0.0).toDouble(),
      reviewsCount: map['reviewsCount'] ?? 0,
      points: map['points'] ?? 0,
      wilaya: map['wilaya'] ?? '',
      region: map['region'] ?? '',
      price: map['price'] ?? '',
      longitude: map['longitude'] ?? '',
      latitude: map['latitude'] ?? '',
      category: map['category'] ?? '',
      requiredPoints: map['requiredPoints'] ?? 0,
      isSecret: map['isSecret'] ?? false,
      yearOfCreation: map['yearOfCreation'] ?? '',
      description: map['description'] ?? '',
      architecture: map['architecture'] ?? '',
      whyVisit: map['whyVisit'] ?? '',
    );
  }
}
