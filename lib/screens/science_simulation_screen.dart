import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class ScienceSimulationScreen extends StatefulWidget {
  const ScienceSimulationScreen({super.key});

  @override
  State<ScienceSimulationScreen> createState() => _ScienceSimulationScreenState();
}

class _ScienceSimulationScreenState extends State<ScienceSimulationScreen> {
  // State variables for the simulation parameters
  double _angle = 45.0; // Angle in degrees
  double _height = 0.5; // Normalized height (0.0 to 1.0)

  void _handleReset() {
    setState(() {
      _angle = 45.0;
      _height = 0.5;
    });
    print('Simulation parameters reset.');
  }

  void _handleDrop() {
    print('Starting simulation with Angle: $_angle, Height: $_height');
    // Implement simulation logic here (e.g., animation, calculation)
  }

  // Widget for the main visual simulation area
  Widget _buildSimulationVisual() {
    // The visual uses an image placeholder for the simulation graphics.
    return Container(
      height: 350,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.blueLight, // Background color for the simulation area
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          'assets/images/image 190.png', // Placeholder asset
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // Widget for a single parameter control (Slider)
  Widget _buildParameterControl(String label, double value, ValueChanged<double> onChanged, {required double min, required double max}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: AppFonts.Sub1.copyWith(color: AppColors.greyDarker),
              ),
              // Display the current value (formatted)
              Text(
                label == 'Angle' ? '${value.toInt()}°' : '${(value * 100).toInt()}%',
                style: AppFonts.Sub1.copyWith(color: AppColors.blueNormal),
              ),
            ],
          ),
        ),
        SizedBox(
          width: double.infinity, // Ensures max width
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.blueNormalHover,
              inactiveTrackColor: AppColors.greyLight,
              thumbColor: AppColors.blueNormal,
              overlayColor: AppColors.blueLightHover,
              trackHeight: 5.0,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7.0),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ),

        const SizedBox(height: 5),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(
        title: 'Science Simulations',
      ),
      body: Column(
        children: [
          // --- Scrollable Content Area ---
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Simulation Visual
                  _buildSimulationVisual(),
                  const SizedBox(height: 20),

                  // Parameter Controls
                  Container(
                    child: Column(
                      children: [
                        // Angle Slider
                        _buildParameterControl(
                          'Angle',
                          _angle,
                              (newValue) {
                            setState(() {
                              _angle = newValue;
                            });
                          },
                          min: 0.0,
                          max: 90.0,
                        ),

                        // Height Slider
                        _buildParameterControl(
                          'Height',
                          _height,
                              (newValue) {
                            setState(() {
                              _height = newValue;
                            });
                          },
                          min: 0.0,
                          max: 1.0,
                        ),

                        // Action Buttons
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Row(
                            children: [
                              // Reset Button
                              Expanded(
                                child: CustomButton(
                                  text: 'Reset',
                                  onPressed: _handleReset,
                                  style: ButtonStyle.blueLight, // Assuming a light button style
                                  height: 40,
                                  width: double.infinity,
                                ),
                              ),
                              const SizedBox(width: 16),

                              // Drop! Button
                              Expanded(
                                child: CustomButton(
                                  text: 'Drop!',
                                  onPressed: _handleDrop,
                                  style: ButtonStyle.blueDark, // Assuming a strong blue style
                                  height: 40,
                                  width: double.infinity,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          // --- Fixed Bottom Tip Banner ---
          const BottomTipBanner(
            tipText: "Loopy's Tip: Play with the elements on screen to learn by experimentation",
            iconAssetPath: 'assets/images/loopy_icon.png', // Placeholder asset
          ),
        ],
      ),
    );
  }
}