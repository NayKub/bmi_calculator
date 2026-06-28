// lib/models/bmi_category.dart
class BmiCategory {
  final String range;
  final String title;
  final String summary;
  final List<String> details;

  BmiCategory({
    required this.range,
    required this.title,
    required this.summary,
    this.details = const [],
  });
}