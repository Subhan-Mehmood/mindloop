import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/app_routes.dart';
import '../constants/custom_navbar.dart';

// --- CircleItem Class (Keep this as is) ---
class CircleItem {
  final int id;
  final String label;
  final bool isCompleted;
  final bool isStartPoint;
  final bool isSpecial; // For Chest/Other special nodes
  final double progressValue;


  CircleItem({
    required this.id,
    required this.label,
    this.isCompleted = false,
    this.isStartPoint = false,
    this.isSpecial = false,
    this.progressValue = 0.0,

  });
}

// --- Screen State ---
class LearningpathWorldmapLayoutScreen extends StatefulWidget {
  const LearningpathWorldmapLayoutScreen({super.key});

  @override
  State<LearningpathWorldmapLayoutScreen> createState() => _LearningpathWorldmapLayoutScreenState();
}

class _LearningpathWorldmapLayoutScreenState extends State<LearningpathWorldmapLayoutScreen> {
  int _currentNavIndex = 1;
  late List<CircleItem> _circleItems;
  final int _currentSection = 2;
  final int _currentUnit = 17;
  final String _currentTopic = "Topic Name";

  @override
  void initState() {
    super.initState();
    _initializeCircles();
  }

  // Define the non-linear path based on the image_0fb97e.png layout
  void _initializeCircles() {
    _circleItems = [
      // Checkmark Node (Completed) - Top Left
      CircleItem(id: 1, label: "", isCompleted: true),

      // Node 6 - Left Middle
      CircleItem(id: 2, label: "6", ),

      // Node 7 - Left Middle Below 6
      CircleItem(id: 3, label: "7", ),

      // Start/Current Node (Star) - Center Left
      CircleItem(id: 4, label: "Start", isStartPoint: true, progressValue: 0.8, ),

      // Loopy with Book - Top Center Right (Non-interactive visual element)
      // Node 9 - Center Right
      CircleItem(id: 5, label: "9", progressValue: 0.3, ),

      // Chest (Special Node) - Bottom Right
      CircleItem(id: 6, label: "", isSpecial: true, ),

      // Node 11 - Bottom Center
      CircleItem(id: 7, label: "11", progressValue: 0.5, ),
      CircleItem(id: 8, label: "12", progressValue: 0.6, ),

      CircleItem(id: 9, label: "12", progressValue: 0.6, ),

      CircleItem(id: 10, label: "12", progressValue: 0.6, ),

      CircleItem(id:11, label: "12", progressValue: 0.6, ),

    ];
  }

  void _onCircleTapped(CircleItem item) {
    if (kDebugMode) {
      print('Tapped item: ${item.label}');
    }
    // Add logic to navigate or start the lesson
  }

  // --- UI Builder Methods ---
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header Section
          SizedBox(height: 40,),
          Container(
            padding: EdgeInsets.all(10),
              child: _buildHeader()
          ),
Expanded(
  child: Container(
    width: double.infinity ,
    child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 0),
                  child: Column(
                    children: List.generate(_circleItems.length, (index) {
                      final item = _circleItems[index];

                      // Create a smooth horizontal sine wave
                      final double amplitude = 120;
                      final double frequency = 0.75;
                      final double phaseShift = 0;
                      final double xOffset = amplitude * sin(index * frequency + phaseShift);

                      // Check extremes
                      bool isRightExtreme = xOffset > amplitude - 8;
                      bool isLeftExtreme = xOffset < -amplitude + 8;

                      return SizedBox(
                        height: 110,
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.center,
                          children: [
                            // Circle node (moved horizontally)
                            Transform.translate(
                              offset: Offset(xOffset, 0),
                              child: _buildCircle(item),
                            ),

                            // Show Loopy image when circle is at extreme right
                            if (isRightExtreme)
                              Positioned(
                                left: MediaQuery.of(context).size.width / 2 - xOffset - 165, // place on left
                                child: Column(
                                  children: [
                                    Image.asset(
                                      "assets/images/image 37.png",
                                      width: 120,
                                      height: 120,
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: List.generate(3, (i) => const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 25,
                                      )),
                                    ),
                                  ],
                                ),
                              ),

                            // Show Loopy image when circle is at extreme left
                            if (isLeftExtreme)
                              Positioned(
                                right: MediaQuery.of(context).size.width / 2 + xOffset - 165, // place on right
                                child: Column(
                                  children: [
                                    Image.asset(
                                      'assets/images/image 37.png',
                                      width: 120,
                                      height: 120,
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: List.generate(3, (i) => const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 25,
                                      )),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      );
                    }),




                  ),
                ),
  ),
),



          // Navigation Bar
          Container(
            padding: EdgeInsets.only(left: 10, right: 10, bottom: 10),
            child: CustomNavBar(
              currentIndex: _currentNavIndex,
              onTap: (index) {
                setState(() => _currentNavIndex = index);
              },
            ),
          ),
        ],
      ),
      // Removed FloatingActionButton as it was for debugging circle adding
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueNormal,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Section $_currentSection, Unit $_currentUnit",
                style: AppFonts.Sub1.copyWith(
                  color: AppColors.greyLight,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _currentTopic,
                style: AppFonts.H2.copyWith(
                  color: AppColors.greyLight,
                ),
              ),
            ],
          ),
          InkWell(
            onTap: () { print("Menu tapped"); },
            child: const Icon(Icons.menu, color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }

  Widget _buildCircle(CircleItem item) {
    // --- Special Node (Chest) ---
    if (item.isSpecial) {
      return InkWell(
        onTap: () => _onCircleTapped(item),
        child: Image.asset(
          'assets/images/treasure.png',
          width: 55,
          height: 55,
        ),
      );
    }

    // --- Completed Node (Checkmark) ---
    if (item.isCompleted) {
      return InkWell(
        onTap: () => _onCircleTapped(item),
        child: Container(
          width: 55,
          height: 55,
          decoration: BoxDecoration(
            color: const Color(0xFF4DD0E1), // teal-blue check color
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Icon(Icons.check, color: Colors.white, size: 28),
        ),
      );
    }



    // --- Start Node (Star inside outlined circle) ---
    if (item.isStartPoint) {
      return InkWell(
        onTap: () => _onCircleTapped(item),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Hovering "Start" label
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              margin: const EdgeInsets.only(bottom: 6), // space between label and circle
              decoration: BoxDecoration(
                color: const Color(0xFFE3F2FD),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Start',
                style: AppFonts.Sub1.copyWith(
                  color: AppColors.blueNormal,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // The main circle below the label
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.greyLightActive, width: 5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: Container(
                  width: 55,
                  height: 55,
                  decoration: const BoxDecoration(
                    color: AppColors.blueNormal,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.star, color: Colors.white, size: 28),
                ),
              ),
            ),
          ],
        ),
      );
    }


    // --- Default Node (e.g. “6”, “7”, “9”) ---
    return InkWell(
      onTap: () => _onCircleTapped(item),
      child: Container(
        width: 55,
        height: 55,
        decoration: BoxDecoration(
          color: AppColors.blueNormal,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            item.label,
            style: AppFonts.B1.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

}