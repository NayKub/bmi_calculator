// lib/utils/bmi_logic.dart
import 'dart:math';
import '../models/bmi_category.dart';
import 'data.dart';

class BmiLogic {
  static double calculateBmi(double weightKg, double heightCm) {
    if (heightCm <= 0 || weightKg <= 0) return 0;
    return weightKg / pow(heightCm / 100, 2);
  }

  static BmiCategory determineCategory(double bmi) {
    if (bmi < 18.5) return bmiCategories[0];
    if (bmi < 23.0) return bmiCategories[1]; // เปลี่ยนจาก <= 22.9 เป็น < 23.0 เพื่อรองรับค่าทศนิยมที่ละเอียดอย่าง 22.95
    if (bmi < 25.0) return bmiCategories[2]; // เปลี่ยนจาก <= 24.9 เป็น < 25.0
    if (bmi < 30.0) return bmiCategories[3]; // เปลี่ยนจาก <= 29.9 เป็น < 30.0
    return bmiCategories[4];
  }
}