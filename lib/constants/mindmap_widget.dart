import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';

class MindMapWidget extends StatefulWidget {
  final Function(String)? onNodeTap;

  const MindMapWidget({super.key, this.onNodeTap});

  @override
  State<MindMapWidget> createState() => _MindMapWidgetState();
}

class _MindMapWidgetState extends State<MindMapWidget> {
  String _selectedNode = '';
  int _visibilityLevel = 0; // 0: Main Idea only, 1: Show Ideas, 2: Show Subs
  String? _expandedIdeaId; // Track which specific idea is expanded

  void _onNodeTap(String nodeName, String? nodeId) {
    setState(() {
      _selectedNode = nodeName;

      if (nodeName == 'Main Idea') {
        if (_visibilityLevel == 0) {
          _visibilityLevel = 1; // Show all Ideas
          _expandedIdeaId = null;
        } else {
          _visibilityLevel = 0; // Reset to main idea only
          _expandedIdeaId = null;
        }
      } else if (nodeName.contains('Idea') && nodeId != null) {
        if (_visibilityLevel == 1) {
          _visibilityLevel = 2; // Show Subs for this specific idea
          _expandedIdeaId = nodeId;
        } else if (_visibilityLevel == 2 && _expandedIdeaId == nodeId) {
          // If clicking the same idea again, go back to ideas level
          _visibilityLevel = 1;
          _expandedIdeaId = null;
        } else if (_visibilityLevel == 2) {
          // If clicking a different idea, switch to that one
          _expandedIdeaId = nodeId;
        }
      }
    });
    widget.onNodeTap?.call(nodeName);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      padding: const EdgeInsets.all(24.0),
      child: Stack(
        children: [
          CustomPaint(
            size: const Size(double.infinity, 300),
            painter: MindMapLinesPainter(
              visibilityLevel: _visibilityLevel,
              expandedIdeaId: _expandedIdeaId,
            ),
          ),
          _buildMindMapNodes(),
        ],
      ),
    );
  }

  Widget _buildMindMapNodes() {
    return Stack(
      children: [
        // Main Idea - Always visible
        Positioned(
          left: 130,
          top: 100,
          child: _buildMindMapNode(
            'Main Idea',
            AppColors.violetLightActive,
            100.0,
            isCenter: true,
            isVisible: true,
            onTap: () => _onNodeTap('Main Idea', null),
          ),
        ),

        // Top Left Idea
        Positioned(
          left: 40,
          top: 40,
          child: _buildMindMapNode(
            'Idea',
            AppColors.redLightActive,
            70.0,
            isVisible: _visibilityLevel >= 1,
            onTap: () => _onNodeTap('Idea', 'top_left'),
          ),
        ),
        // Top Right Idea
        Positioned(
          left: 260,
          top: 40,
          child: _buildMindMapNode(
            'Idea',
            AppColors.redLightActive,
            70.0,
            isVisible: _visibilityLevel >= 1,
            onTap: () => _onNodeTap('Idea', 'top_right'),
          ),
        ),
        // Bottom Left Idea
        Positioned(
          left: 40,
          top: 200,
          child: _buildMindMapNode(
            'Idea',
            AppColors.redLightActive,
            70.0,
            isVisible: _visibilityLevel >= 1,
            onTap: () => _onNodeTap('Idea', 'bottom_left'),
          ),
        ),
        // Bottom Right Idea
        Positioned(
          left: 260,
          top: 210,
          child: _buildMindMapNode(
            'Idea',
            AppColors.redLightActive,
            70.0,
            isVisible: _visibilityLevel >= 1,
            onTap: () => _onNodeTap('Idea', 'bottom_right'),
          ),
        ),

        // Sub nodes for Top Left Idea
        Positioned(
          left: 110,
          top: 10,
          child: _buildMindMapNode(
            'Sub',
            AppColors.greenLight,
            50.0,
            isVisible: _visibilityLevel >= 2 && _expandedIdeaId == 'top_left',
            onTap: () => _onNodeTap('Sub', 'sub_tl'),
          ),
        ),

        // Sub nodes for Top Right Idea
        Positioned(
          left: 285,
          top: 120,
          child: _buildMindMapNode(
            'Sub',
            AppColors.greenLight,
            50.0,
            isVisible: _visibilityLevel >= 2 && _expandedIdeaId == 'top_right',
            onTap: () => _onNodeTap('Sub', 'sub_tr'),
          ),
        ),

        // Sub nodes for Bottom Left Idea
        Positioned(
          left: 25,
          top: 140,
          child: _buildMindMapNode(
            'Sub',
            AppColors.greenLight,
            50.0,
            isVisible: _visibilityLevel >= 2 && _expandedIdeaId == 'bottom_left',
            onTap: () => _onNodeTap('Sub', 'sub_bl'),
          ),
        ),

        // Sub nodes for Bottom Right Idea
        Positioned(
          left: 265,
          top: 290,
          child: _buildMindMapNode(
            'Sub',
            AppColors.greenLight,
            50.0,
            isVisible: _visibilityLevel >= 2 && _expandedIdeaId == 'bottom_right',
            onTap: () => _onNodeTap('Sub', 'sub_br'),
          ),
        ),
      ],
    );
  }

  Widget _buildMindMapNode(String text, Color color, double size, {
    bool isCenter = false,
    bool isVisible = true,
    required VoidCallback onTap,
  }) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: isVisible ? 1.0 : 0.0,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(8),
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: isCenter
                  ? AppFonts.H3.copyWith(
                color: AppColors.blueDarker,
                fontWeight: FontWeight.bold,
              )
                  : AppFonts.LabelH.copyWith(
                color: AppColors.violetDarker,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MindMapLinesPainter extends CustomPainter {
  final int visibilityLevel;
  final String? expandedIdeaId;

  MindMapLinesPainter({required this.visibilityLevel, this.expandedIdeaId});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.greyNormal
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    // Lines from center to main nodes - Visible at level 1 and above
    if (visibilityLevel >= 1) {
      // Center to Top Left
      canvas.drawLine(const Offset(150, 130), const Offset(70, 80), paint);
      // Center to Top Right
      canvas.drawLine(const Offset(190, 130), const Offset(290, 80), paint);
      // Center to Bottom Left
      canvas.drawLine(const Offset(150, 170), const Offset(70, 240), paint);
      // Center to Bottom Right
      canvas.drawLine(const Offset(190, 170), const Offset(290, 240), paint);
    }

    // Lines from main nodes to sub nodes - Visible only for expanded idea at level 2
    if (visibilityLevel >= 2) {
      switch (expandedIdeaId) {
        case 'top_left':
        // Top Left to Sub TL
          canvas.drawLine(const Offset(70, 80), const Offset(120, 50), paint);
          break;
        case 'top_right':
        // Top Right to Sub TR
          canvas.drawLine(const Offset(290, 80), const Offset(300, 120), paint);
          break;
        case 'bottom_left':
        // Bottom Left to Sub BL
          canvas.drawLine(const Offset(70, 240), const Offset(50, 170), paint);
          break;
        case 'bottom_right':
        // Bottom Right to Sub BR
          canvas.drawLine(const Offset(290, 240), const Offset(290, 290), paint);
          break;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}