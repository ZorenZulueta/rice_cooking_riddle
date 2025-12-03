class RiceVariety {
  final String name;
  final String description;
  final String waterRatio;
  final String cookTime;
  final String soaking;
  final String method;
  final List<String> tips;
  final String imagePath;

  RiceVariety({
    required this.name,
    required this.description,
    required this.waterRatio,
    required this.cookTime,
    required this.soaking,
    required this.method,
    required this.tips,
    required this.imagePath,
  });
}