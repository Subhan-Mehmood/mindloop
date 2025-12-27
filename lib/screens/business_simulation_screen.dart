import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import 'package:fl_chart/fl_chart.dart';

class BusinessSimulationScreen extends StatefulWidget {
  const BusinessSimulationScreen({super.key});

  @override
  State<BusinessSimulationScreen> createState() =>
      _BusinessSimulationScreenState();
}

class _BusinessSimulationScreenState extends State<BusinessSimulationScreen> {
  double _revenue = 75.0;
  double _customers = 65.0;

  final List<FlSpot> _revenueData = [
    FlSpot(0, 30),
    FlSpot(1, 45),
    FlSpot(2, 60),
    FlSpot(3, 75),
    FlSpot(4, 90),
    FlSpot(5, 105),
    FlSpot(6, 120),
  ];

  final List<FlSpot> _customerData = [
    FlSpot(0, 20),
    FlSpot(1, 35),
    FlSpot(2, 50),
    FlSpot(3, 65),
    FlSpot(4, 80),
    FlSpot(5, 95),
    FlSpot(6, 110),
  ];

  void _handleReduceExpenses() {
    setState(() {
      _revenue = (_revenue * 0.9).clamp(0, 120);
      _customers = (_customers * 0.95).clamp(0, 120);
    });
  }

  void _handleInvestInMarketing() {
    setState(() {
      _revenue = (_revenue * 1.15).clamp(0, 120);
      _customers = (_customers * 1.2).clamp(0, 120);
    });
  }

  void _handlePrevious() {
    // Handle previous button action
  }

  void _handleNext() {
    // Handle next button action
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Business Simulation'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Startup Metrics',
                    style: AppFonts.Sub1.copyWith(
                      color: AppColors.blueNormalActive,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Updated Graph Container
                  Container(
                    width: double.infinity,
                    height: 230,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.greyLightHover,
                        width: 1,
                      ),
                    ),
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: true,
                          drawHorizontalLine: true,
                          horizontalInterval: 30,
                          verticalInterval: 1,
                          getDrawingHorizontalLine: (value) {
                            return FlLine(
                              color: AppColors.greyLightHover,
                              strokeWidth: 1,
                            );
                          },
                          getDrawingVerticalLine: (value) {
                            return FlLine(
                              color: AppColors.greyLightHover,
                              strokeWidth: 1,
                            );
                          },
                        ),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 1,
                              getTitlesWidget: (value, meta) {
                                final times = [
                                  '00:00',
                                  '01:00',
                                  '02:00',
                                  '03:00',
                                  '04:00',
                                  '05:00',
                                  '06:00',
                                ];
                                return value.toInt() < times.length
                                    ? Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    times[value.toInt()],
                                    style: AppFonts.Label.copyWith(
                                      color: AppColors.greyDarker,
                                      fontSize: 10,
                                    ),
                                  ),
                                )
                                    : const SizedBox();
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 30,
                              getTitlesWidget: (value, meta) {
                                final values = [0, 30, 60, 90, 120];
                                if (values.contains(value.toInt())) {
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 4.0), // Reduced padding
                                    child: Text(
                                      value.toInt().toString(),
                                      style: AppFonts.Label.copyWith(
                                        color: AppColors.greyDarker,
                                        fontSize: 9, // Slightly smaller font
                                      ),
                                      maxLines: 1, // Prevent wrapping
                                      overflow: TextOverflow.visible,
                                    ),
                                  );
                                }
                                return const SizedBox();
                              },
                              reservedSize: 28, // Reserve enough space for labels
                            ),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        borderData: FlBorderData(
                          show: false, // Remove the border around the chart
                        ),
                        minX: 0,
                        maxX: 6,
                        minY: 0,
                        maxY: 120,
                        lineTouchData: LineTouchData(enabled: false),
                        lineBarsData: [
                          // Revenue line (blue)
                          LineChartBarData(
                            spots: _revenueData,
                            isCurved: false, // Straight lines like in the image
                            color: AppColors.blueDark,
                            barWidth: 2,
                            isStrokeCapRound: true,
                            belowBarData: BarAreaData(show: false),
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) {
                                return FlDotCirclePainter(
                                  radius: 3,
                                  color: AppColors.blueDark,
                                  strokeWidth: 0,
                                );
                              },
                            ),
                          ),
                          // Customer line (violet)
                          LineChartBarData(
                            spots: _customerData,
                            isCurved: false, // Straight lines like in the image
                            color: AppColors.violetNormalActive,
                            barWidth: 2,
                            isStrokeCapRound: true,
                            belowBarData: BarAreaData(show: false),
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) {
                                return FlDotCirclePainter(
                                  radius: 3,
                                  color: AppColors.violetNormalActive,
                                  strokeWidth: 0,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMetricLabel(
                        color: AppColors.blueDark,
                        text: 'Monthly Revenue',
                        value: _revenue.toInt(),
                      ),
                      _buildMetricLabel(
                        color: AppColors.violetNormalActive,
                        text: 'Customer Growth',
                        value: _customers.toInt(),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: _buildActionButton(
                          text: 'Reduce Expenses',
                          onPressed: _handleReduceExpenses,
                          color: AppColors.blueLightActive,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildActionButton(
                          text: 'Invest In Marketing',
                          onPressed: _handleInvestInMarketing,
                          color: AppColors.blueLightActive,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 100),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        'assets/images/image 48.png',
                        width: 80,
                        height: 100,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.blueLightActive,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                              bottomRight: Radius.circular(12),
                            ),
                          ),
                          child: Text(
                            'What is your next move?',
                            style: AppFonts.B1.copyWith(
                              color: AppColors.greyDarker,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 2),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          Container(
            color: Colors.transparent,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 16.0,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: 'Previous',
                          onPressed: _handlePrevious,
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

                BottomTipBanner(
                  tipText:
                  "Learning by doing a business simulation is the best way to train!",
                  iconAssetPath: 'assets/images/loopy_icon.png',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricLabel({
    required Color color,
    required String text,
    required int value,
  }) {
    return Column(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(height: 4),
        Text(text, style: AppFonts.Sub1.copyWith(color: AppColors.greyDark)),
        Text(
          value.toString(),
          style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String text,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.blueNormal, width: 1),
      ),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          text,
          style: AppFonts.B1.copyWith(color: AppColors.blueDarker),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}