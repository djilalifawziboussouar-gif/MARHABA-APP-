class Wilaya {
  final String id;
  final String name;
  final String regionId;
  final String imagePath;
  final String arabicName;

  Wilaya({
    required this.id,
    required this.name,
    required this.regionId,
    required this.imagePath,
    required this.arabicName,
  });

  factory Wilaya.fromJson(Map<String, dynamic> json) {
    return Wilaya(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      regionId: json['regionId'] ?? '',
      imagePath: json['imagePath'] ?? '',
      arabicName: json['arabicName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'regionId': regionId,
      'imagePath': imagePath,
      'arabicName': arabicName,
    };
  }
}
