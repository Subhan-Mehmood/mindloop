import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_fonts.dart';

class ProgressiveCardsWidget extends StatefulWidget {
  final List<Map<String, dynamic>> cards;
  final int currentCardIndex;
  final Function(int) onCardTap;

  const ProgressiveCardsWidget({
    super.key,
    required this.cards,
    required this.currentCardIndex,
    required this.onCardTap,
  });

  @override
  State<ProgressiveCardsWidget> createState() => _ProgressiveCardsWidgetState();
}

class _ProgressiveCardsWidgetState extends State<ProgressiveCardsWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < widget.cards.length; i++)
          if (i <= widget.currentCardIndex)
            Column(
              children: [
                if (i > 0)
                  Column(
                    children: [
                      const SizedBox(height: 16),
                      _buildArrow(),
                      const SizedBox(height: 16),
                    ],
                  ),

                GestureDetector(
                  onTap: i == widget.currentCardIndex ? () => widget.onCardTap(i) : null,
                  child: Opacity(
                    opacity: i <= widget.currentCardIndex ? 1.0 : 0.0,
                    child: _InfographicCard(
                      title: widget.cards[i]['title'],
                      description: widget.cards[i]['description'],
                      iconPath: widget.cards[i]['iconPath'],
                      color: widget.cards[i]['color'],
                      iconColor: widget.cards[i]['iconColor'],
                      isClickable: i == widget.currentCardIndex,
                    ),
                  ),
                ),
              ],
            ),
      ],
    );
  }

  Widget _buildArrow() {
    return Container(
      height: 40,
      child: CustomPaint(
        size: const Size(24, 40),
        painter: _ArrowPainter(),
      ),
    );
  }
}

class _InfographicCard extends StatelessWidget {
  final String title;
  final String description;
  final String iconPath;
  final Color color;
  final Color iconColor;
  final bool isClickable;

  const _InfographicCard({
    required this.title,
    required this.description,
    required this.iconPath,
    required this.color,
    required this.iconColor,
    required this.isClickable,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Image.asset(
                iconPath,
                width: 24,
                height: 24,
                color: iconColor,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppFonts.Sub1.copyWith(
                    color: AppColors.greyDarker,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: AppFonts.Label.copyWith(color: AppColors.greyDarker),
                ),
              ],
            ),
          ),

          if (isClickable)
            Image.asset(
              'assets/icons/Icons-arrow-right.png',
              width: 20,
              height: 20,
              color: AppColors.violetNormalActive,
            ),
        ],
      ),
    );
  }
}

class _ArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.greyNormal
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width / 2, size.height - 10);
    path.lineTo(size.width / 2 - 5, size.height - 15);
    path.moveTo(size.width / 2, size.height - 10);
    path.lineTo(size.width / 2 + 5, size.height - 15);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}