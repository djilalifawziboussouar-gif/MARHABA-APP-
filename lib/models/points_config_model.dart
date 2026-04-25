class PointsConfigModel {
  final int visitPoints;
  final int reviewPoints;
  final int sharePoints;
  final int dailyLoginPoints;
  final int secretSiteUnlockPoints;
  final int maxPointsPerDay;

  PointsConfigModel({
    this.visitPoints = 50,
    this.reviewPoints = 10,
    this.sharePoints = 5,
    this.dailyLoginPoints = 2,
    this.secretSiteUnlockPoints = 500,
    this.maxPointsPerDay = 200,
  });

  factory PointsConfigModel.fromMap(Map<String, dynamic> map) {
    return PointsConfigModel(
      visitPoints: map['visitPoints'] ?? 50,
      reviewPoints: map['reviewPoints'] ?? 10,
      sharePoints: map['sharePoints'] ?? 5,
      dailyLoginPoints: map['dailyLoginPoints'] ?? 2,
      secretSiteUnlockPoints: map['secretSiteUnlockPoints'] ?? 500,
      maxPointsPerDay: map['maxPointsPerDay'] ?? 200,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'visitPoints': visitPoints,
      'reviewPoints': reviewPoints,
      'sharePoints': sharePoints,
      'dailyLoginPoints': dailyLoginPoints,
      'secretSiteUnlockPoints': secretSiteUnlockPoints,
      'maxPointsPerDay': maxPointsPerDay,
    };
  }
}
