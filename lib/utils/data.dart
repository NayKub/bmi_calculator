// lib/utils/data.dart
import '../models/bmi_category.dart';

final List<BmiCategory> bmiCategories = [
  BmiCategory(
    range: '< 18.5',
    title: 'UNDERWEIGHT',
    summary: 'FOCUS ON GAINING WEIGHT SAFELY BY EATING CALORIE-DENSE, NUTRIENT-RICH FOODS LIKE NUTS, AVOCADOS, AND LEAN PROTEINS ACROSS FREQUENT, SMALLER MEALS. INCORPORATE STRENGTH TRAINING TO BUILD MUSCLE MASS RATHER THAN FAT, AND CONSULT A DOCTOR TO RULE OUT NUTRITIONAL DEFICIENCIES.',
    details: [
      'Focus on Nutrient Density: Prioritize foods that pack a lot of calories and nutrients into smaller volumes, like nuts, seeds, avocados, eggs, and full-fat dairy.',
      'Incorporate Strength Training: Focus on resistance exercises (lifting weights or bodyweight movements) rather than heavy cardio. This helps ensure that any weight you gain is healthy lean muscle mass.',
      'Eat Frequently: If a fast metabolism or low appetite makes big meals tough, aim for 5 to 6 smaller meals or hearty snacks throughout the day.'
    ],
  ),
  BmiCategory(
    range: '18.5 - 22.9',
    title: 'NORMAL WEIGHT',
    summary: 'MAINTAIN YOUR HEALTHY WEIGHT BY BALANCING YOUR DAILY CALORIE INTAKE WITH CONSISTENT PHYSICAL ACTIVITY. AIM FOR AT LEAST 150 MINUTES OF MODERATE EXERCISE PER WEEK, CHOOSE WHOLE FOODS, AND CONTINUE GETTING ANNUAL MEDICAL CHECK-UPS TO MONITOR INTERNAL HEALTH MARKERS.',
    details: [
      'Monitor Early Metabolic Markers: In Asian populations, metabolic changes can begin occurring even at a lower body weight. Keep an eye on your blood pressure, fasting blood glucose, and cholesterol.',
      'Maintain Dietary Variety: Use this stable baseline to focus on longevity. Aim for a wide mix of whole grains, lean proteins, healthy fats, and a colorful array of fruits and vegetables.',
      'Establish Sleep and Stress Routines: Guard your health by managing sleep (7 to 9 hours) and chronic stress, both of which can quietly shift your metabolism and metabolic health over time.'
    ],
  ),
  BmiCategory(
    range: '23.0 - 24.9',
    title: 'OVERWEIGHT / PRE-OBESE',
    summary: 'TAKE EARLY ACTION TO PREVENT ENTERING THE OBESITY RANGE BY PRACTICING PORTION CONTROL AND CUTTING BACK ON REFINED SUGARS AND PROCESSED FOODS. INCREASE YOUR DAILY PHYSICAL ACTIVITY, MONITOR YOUR WEIGHT WEEKLY, AND AIM FOR SMALL, SUSTAINABLE LIFESTYLE CHANGES.',
    details: [
      'WEIGHT MAINTENANCE: KEEP BALANCE BY CONSUMING THE SAME AMOUNT OF CALORIES THAT YOUR BODY BURNS DAILY.',
      'Track Your Waist Circumference: Visceral fat (fat stored around internal organs) carries higher health risks. Keep a closer watch on waist measurements—aiming under 90 cm for men and under 80 cm for women—as a health metric.',
      'Make Minor Structural Tweaks: This is a perfect buffer zone to prevent further weight gain. Small changes like swapping liquid calories, tracking sneaky cooking fats, and cutting down on highly processed snacks work wonders.'
    ],
  ),
  BmiCategory(
    range: '25.0 - 29.9',
    title: 'OBESE CLASS 1',
    summary: 'AIM FOR GRADUAL, SAFE WEIGHT LOSS BY CREATING A DAILY CALORIC DEFICIT THROUGH A HIGH-FIBER, LOW-CALORIE DIET RICH IN VEGETABLES AND WHOLE GRAINS. SCHEDULE A MEDICAL SCREENING FOR METABOLIC SYNDROME OR PRE-DIABETES, AND ESTABLISH A STRUCTURED WORKOUT ROUTINE.',
    details: [
      'Aim for Sustainable Deficits: Avoid restrictive crash diets that cause you to lose muscle. Target a gentle calorie deficit for a slow, steady weight loss of about 0.5 to 1 pound per week.',
      'Protect Your Joints: If you experience any physical discomfort, opt for low-impact cardio like cycling, rowing, swimming, or using the elliptical to keep your heart healthy without straining your joints.',
      'Aim for the 150-Minute Rule: Commit to at least 150 minutes of moderate aerobic activity weekly, paired with two days of strength training to keep your metabolism highly active.'
    ],
  ),
  BmiCategory(
    range: '> 30.0',
    title: 'OBESE CLASS 2',
    summary: 'PRIORITIZE PROFESSIONAL MEDICAL GUIDANCE FROM A DOCTOR OR DIETITIAN TO MANAGE WEIGHT REDUCTION SAFELY AND EFFECTIVELY. ENGAGE IN LOW-IMPACT EXERCISES LIKE SWIMMING OR CYCLING TO PROTECT YOUR JOINTS, AND DISCUSS CLINICAL OPTIONS IF LIFESTYLE MODIFICATIONS ARE NOT ENOUGH.',
    details: [
      'ATarget a 5% to 10% Shift: Do not get overwhelmed by standard ideal-weight charts. Losing just 5% to 10% of your current body weight drastically improves blood sugar control, heart health, and energy levels.',
      'Focus on Inflammation and Mobility: Prioritize whole, anti-inflammatory foods (like leafy greens, berries, and omega-3 fatty acids) and low-impact movement to reduce systematic strain on the body.',
      'Build a Clinical Support Team: Because complex genetic, hormonal, and environmental factors influence weight at this stage, working with a primary care provider or registered dietitian offers safer, evidence-based results.'
    ],
  ),
];