import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import '../constants/math_graph_widget.dart';

class MathSandboxScreen extends StatefulWidget {
  const MathSandboxScreen({super.key});

  @override
  State<MathSandboxScreen> createState() => _MathSandboxScreenState();
}

class _MathSandboxScreenState extends State<MathSandboxScreen> {
  final TextEditingController _equationController = TextEditingController();

  bool _showGraph = false;
  String _currentEquation = '';
  double _circleHeight = 30.0;
  double _circleWidth = 30.0;

  void _handleReset() {
    setState(() {
      _equationController.clear();
      _circleHeight = 30.0;
      _circleWidth = 30.0;
      _showGraph = false;
      _currentEquation = '';
    });
  }

  void _handleNext() {
    // Handle next button action
    // Navigator.push(...);
  }

  void _onEquationChanged(String value) {
    setState(() {
      _currentEquation = value;
      _showGraph = _isValidEquation(value);
    });
  }

  bool _isValidEquation(String equation) {
    if (equation.isEmpty) return false;

    // Check if it starts with y= (case insensitive)
    final validPattern = RegExp(r'^y\s*=\s*.+$', caseSensitive: false);
    bool isValid = validPattern.hasMatch(equation) && equation.length > 3;

    print("🧮 Equation validation: '$equation' -> $isValid");
    return isValid;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Math Sandbox'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // Graph Container (appears when equation is valid)
                  if (_showGraph && _currentEquation.isNotEmpty)
                    MathGraphWidget(
                      equation: _currentEquation,
                      circleHeight: _circleHeight,
                      circleWidth: _circleWidth,
                    ),

                  SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    height: 60,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.greyLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _equationController,
                      onChanged: _onEquationChanged,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Equation: y = x^2',
                        hintStyle: TextStyle(color: Colors.grey),
                      ),
                      style: AppFonts.Sub1.copyWith(
                        color: AppColors.greyDarkHover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Circle Height and Width Sliders
                  Row(
                    children: [
                      Expanded(
                        child: _buildSliderControl(
                          value: _circleHeight,
                          onChanged: (newValue) {
                            setState(() {
                              _circleHeight = newValue;
                            });
                          },
                          label: 'Circle Height',
                          valueText: _circleHeight.toInt().toString(),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildSliderControl(
                          value: _circleWidth,
                          onChanged: (newValue) {
                            setState(() {
                              _circleWidth = newValue;
                            });
                          },
                          label: 'Circle Width',
                          valueText: _circleWidth.toInt().toString(),
                        ),
                      ),
                    ],
                  ),

                  // Add extra space at the bottom of scrollable content
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          // Fixed Bottom Section
          Container(
            color: Colors.white,
            child: Column(
              children: [
                // Reset and Next Buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: 'Reset',
                          onPressed: _handleReset,
                          style: ButtonStyle.blueLight,
                          height: 40,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomButton(
                          text: 'Next',
                          onPressed: _handleNext,
                          style: ButtonStyle.blueDark,
                          height: 40,
                        ),
                      ),
                    ],
                  ),
                ),

                // Fixed Tip Banner
                BottomTipBanner(
                  tipText: 'physics is used to create a lot of amazing structures around us!',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderControl({
    required double value,
    required Function(double) onChanged,
    required String label,
    required String valueText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppFonts.Sub1.copyWith(
            color: AppColors.greyDarkActive,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.blueLightHover),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              // Decrease button
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.greyLight,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: IconButton(
                  icon: Icon(Icons.remove, size: 16),
                  onPressed: () {
                    if (value > 0) {
                      onChanged(value - 1);
                    }
                  },
                  padding: EdgeInsets.zero,
                ),
              ),

              // Slider
              Expanded(
                child: Slider(
                  value: value,
                  onChanged: onChanged,
                  min: 0,
                  max: 100,
                  divisions: 100,
                  label: valueText,
                  activeColor: AppColors.blueDark,
                  inactiveColor: AppColors.greyLight,
                ),
              ),

              // Increase button
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.greyLight,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: IconButton(
                  icon: Icon(Icons.add, size: 16),
                  onPressed: () {
                    if (value < 100) {
                      onChanged(value + 1);
                    }
                  },
                  padding: EdgeInsets.zero,
                ),
              ),

              // Value display
              Container(
                width: 40,
                alignment: Alignment.center,
                child: Text(
                  valueText,
                  style: AppFonts.H3.copyWith(
                    color: AppColors.greyDarkActive,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _equationController.dispose();
    super.dispose();
  }
}