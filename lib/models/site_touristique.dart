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
}
