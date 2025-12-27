import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';

class FlowchartWidget extends StatelessWidget {
  const FlowchartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            // Start - Lamp doesn't work (Process - Rounded Rectangle)
            _buildProcessBox('Lamp doesn\'t work'),
            _buildArrow(),

            // First decision - Lamp plugged in? (Decision - Diamond)
            _buildDecisionBox('Lamp plugged in?'),

            // Main row for the two branches
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left branch - No (Plug in lamp)
                Expanded(
                  child: Column(
                    children: [
                      _buildArrowLabel('No →'),
                      _buildProcessBox('Plug in lamp'),
                    ],
                  ),
                ),

                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    children: [
                      _buildArrowLabel('Yes →'),
                      _buildDecisionBox('Bulb burned out?'),
                      _buildArrow(),

                      // Sub-branches for bulb decision
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left sub-branch - Yes (Replace bulb)
                          Expanded(
                            child: Column(
                              children: [
                                _buildArrowLabel('Yes →'),
                                _buildProcessBox('Replace bulb'),
                              ],
                            ),
                          ),

                          const SizedBox(width: 8),
                          // Right sub-branch - No (Repair lamp)
                          Expanded(
                            child: Column(
                              children: [
                                _buildArrowLabel('No →'),
                                _buildResultBox('Repair lamp'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildKeyItem(
                    shape: _buildDecisionShape(),
                    label: 'Decision',
                    color: AppColors.yellowLightActive,
                  ),
                  _buildKeyItem(
                    shape: _buildProcessShape(),
                    label: 'Process',
                    color: AppColors.redLightActive,
                  ),
                  _buildKeyItem(
                    shape: _buildResultShape(),
                    label: 'Result',
                    color: AppColors.greenNormal,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProcessBox(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.redLightActive,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.greyDarker,
          width: 1,
        ),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppFonts.Label.copyWith(
          color: AppColors.greyDarker,
        ),
      ),
    );
  }

  Widget _buildDecisionBox(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.yellowLightActive,
        border: Border.all(
          color: AppColors.greyDarker,
          width: 1,
        ),
      ),
      child: ClipPath(
        clipper: DiamondClipper(),
        child: Container(
          width: double.infinity,
          height: 60,
          color: AppColors.yellowLightActive,
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: AppFonts.Label.copyWith(
                color: AppColors.greyDarker,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultBox(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.greenNormal,
        border: Border.all(
          color: AppColors.greyDarker,
          width: 1,
        ),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppFonts.Label.copyWith(
          color: AppColors.greyDarker,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildArrow() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      child: Icon(
        Icons.arrow_downward,
        color: AppColors.greyDarker,
        size: 20,
      ),
    );
  }

  Widget _buildArrowLabel(String label) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: AppFonts.Label.copyWith(
          color: AppColors.greyDarker,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // Key Items
  Widget _buildKeyItem({
    required Widget shape,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        shape,
        const SizedBox(height: 4),
        Text(
          label,
          style: AppFonts.Label.copyWith(
            color: AppColors.greyDarker,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildDecisionShape() {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: AppColors.yellowLightActive,
        border: Border.all(
          color: AppColors.greyDarker,
          width: 1,
        ),
      ),
      child: ClipPath(
        clipper: DiamondClipper(),
        child: Container(
          color: AppColors.yellowLightActive,
        ),
      ),
    );
  }

  Widget _buildProcessShape() {
    return Container(
      width: 40,
      height: 30,
      decoration: BoxDecoration(
        color: AppColors.redLightActive,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: AppColors.greyDarker,
          width: 1,
        ),
      ),
    );
  }

  Widget _buildResultShape() {
    return Container(
      width: 40,
      height: 30,
      decoration: BoxDecoration(
        color: AppColors.greenNormal,
        border: Border.all(
          color: AppColors.greyDarker,
          width: 1,
        ),
      ),
    );
  }
}

class DiamondClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width * 0.5, 0); // Top
    path.lineTo(size.width, size.height * 0.5); // Right
    path.lineTo(size.width * 0.5, size.height); // Bottom
    path.lineTo(0, size.height * 0.5); // Left
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}