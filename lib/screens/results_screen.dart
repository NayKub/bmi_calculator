import 'package:flutter/material.dart';
import '../models/bmi_category.dart';
import '../utils/data.dart';
import 'detail_screen.dart';

class ResultsScreen extends StatelessWidget {
  final double bmi;
  final BmiCategory category;

  const ResultsScreen({super.key, required this.bmi, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                const SizedBox(height: 60),
                // BMI Result Banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('YOUR BMI', style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 1)),
                      Text(
                        bmi.toStringAsFixed(1),
                        style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w200),
                      ),
                      Text(
                        category.title,
                        style: const TextStyle(color: Colors.white, fontSize: 14, letterSpacing: 1),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  child: Row(
                    children: [
                      Expanded(flex: 2, child: Text('BMI RANGE', style: TextStyle(fontSize: 14, color: Colors.white70))),
                      Expanded(flex: 3, child: Text('WEIGHT STATUS', style: TextStyle(fontSize: 14, color: Colors.white70))),
                      Expanded(flex: 4, child: SizedBox()),
                    ],
                  ),
                ),
                const Divider(color: Colors.white54, thickness: 1),
                Expanded(
                  child: ListView.separated(
                    itemCount: bmiCategories.length,
                    separatorBuilder: (_, __) => const Divider(color: Colors.white24, thickness: 1),
                    itemBuilder: (context, index) {
                      final cat = bmiCategories[index];
                      final isCurrentCategory = cat.title == category.title;
                      return InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => DetailScreen(category: cat)),
                        ),
                        child: Container(
                          color: isCurrentCategory ? Colors.white.withOpacity(0.1) : Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Text(cat.range,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: isCurrentCategory ? Colors.white : Colors.white70,
                                      fontWeight: isCurrentCategory ? FontWeight.bold : FontWeight.normal,
                                    )),
                              ),
                              Expanded(
                                flex: 3,
                                child: Text(cat.title,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: isCurrentCategory ? Colors.white : Colors.white70,
                                      fontWeight: isCurrentCategory ? FontWeight.bold : FontWeight.normal,
                                    )),
                              ),
                              Expanded(
                                flex: 4,
                                child: Text(
                                  cat.summary,
                                  style: const TextStyle(fontSize: 11, height: 1.5, color: Colors.white54),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 32,
            right: 32,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.arrow_back, 
                  color: Colors.white, 
                  size: 32),
              ),
            ),
          ),
        ],
      ),
    );
  }
}