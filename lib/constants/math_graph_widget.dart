import 'package:flutter/material.dart';
import 'package:function_tree/function_tree.dart';

class MathGraphWidget extends StatefulWidget {
  final String equation;
  final double circleHeight;
  final double circleWidth;

  const MathGraphWidget({
    Key? key,
    required this.equation,
    this.circleHeight = 30.0,
    this.circleWidth = 30.0,
  }) : super(key: key);

  @override
  _MathGraphWidgetState createState() => _MathGraphWidgetState();
}

class _MathGraphWidgetState extends State<MathGraphWidget> {
  List<Offset> points = [];

  @override
  void initState() {
    super.initState();
    _calculatePoints();
  }

  @override
  void didUpdateWidget(MathGraphWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.equation != widget.equation ||
        oldWidget.circleHeight != widget.circleHeight ||
        oldWidget.circleWidth != widget.circleWidth) {
      _calculatePoints();
    }
  }

  void _calculatePoints() {
    points.clear();

    try {
      String equation = widget.equation.trim();
      print("🔍 Original user equation: '$equation'");

      // Remove 'y=' from the beginning if present
      if (equation.toLowerCase().startsWith('y=')) {
        equation = equation.substring(2).trim();
      }

      // Also remove any remaining 'y' characters that might be at the start
      equation = equation.replaceAll(RegExp(r'^y\s*'), '').trim();

      print("🔍 Cleaned equation: '$equation'");

      // If equation is empty, return
      if (equation.isEmpty) {
        print("❌ Equation is empty");
        return;
      }

      // Apply circle scaling factors to the equation
      // This is where we make the height and width affect the graph
      double heightFactor = widget.circleHeight / 30.0;
      double widthFactor = widget.circleWidth / 30.0;

      // Test if the equation can be parsed
      try {
        String testExpression = equation.replaceAll('x', '(0)');
        testExpression = testExpression.replaceAll(' ', '');
        testExpression = testExpression.replaceAll('y', '');
        final num testResult = testExpression.interpret();
        print("✅ Equation is valid, test result: $testResult");
      } catch (e) {
        print("❌ Equation is invalid: $e");
        return;
      }

      for (double x = -10; x <= 10; x += 0.5) {
        try {
          // Apply width factor to x coordinate
          double scaledX = x * widthFactor;

          // Replace x with the scaled value
          String expression = equation.replaceAll('x', '($scaledX)');
          expression = expression.replaceAll(' ', '');
          expression = expression.replaceAll('y', '');

          print("➡️ x=$scaledX, expression: $expression");

          final num result = expression.interpret();
          // Apply height factor to y coordinate
          final double y = result.toDouble() * heightFactor;

          if (y.isFinite && !y.isNaN) {
            points.add(Offset(x, y)); // Keep original x for display, but calculated with scaled values
          }
        } catch (e) {
          // Skip invalid points for this x value
        }
      }

      print("📊 Total points calculated: ${points.length}");
      print("🎯 Circle Height: ${widget.circleHeight}, Width: ${widget.circleWidth}");
    } catch (e) {
      print('❌ Error parsing equation: $e');
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[50],
      ),
      child: points.length > 1
          ? CustomPaint(
        painter: GraphPainter(
          points,
          circleHeight: widget.circleHeight,
          circleWidth: widget.circleWidth,
        ),
      )
          : Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.graphic_eq, color: Colors.grey, size: 40),
            SizedBox(height: 8),
            Text(
              'Enter a valid equation',
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 4),
            Text(
              'Example: y = x or y = 2*x',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class GraphPainter extends CustomPainter {
  final List<Offset> points;
  final double circleHeight;
  final double circleWidth;

  GraphPainter(this.points, {this.circleHeight = 30.0, this.circleWidth = 30.0});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final axisPaint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 2;

    final gridPaint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 1;

    // Draw axes
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final scale = 15.0;

    // Draw grid lines
    for (double x = -10; x <= 10; x += 2) {
      final gridX = centerX + x * scale;
      canvas.drawLine(
        Offset(gridX, 0),
        Offset(gridX, size.height),
        gridPaint,
      );
    }

    for (double y = -10; y <= 10; y += 2) {
      final gridY = centerY + y * scale;
      canvas.drawLine(
        Offset(0, gridY),
        Offset(size.width, gridY),
        gridPaint,
      );
    }

    // X-axis
    canvas.drawLine(
      Offset(0, centerY),
      Offset(size.width, centerY),
      axisPaint,
    );

    // Y-axis
    canvas.drawLine(
      Offset(centerX, 0),
      Offset(centerX, size.height),
      axisPaint,
    );

    // Draw graph if we have valid points
    if (points.length > 1) {
      final path = Path();
      bool firstPoint = true;

      for (final point in points) {
        final x = centerX + point.dx * scale;
        final y = centerY - point.dy * scale;

        if (x >= 0 && x <= size.width && y >= 0 && y <= size.height) {
          if (firstPoint) {
            path.moveTo(x, y);
            firstPoint = false;
          } else {
            path.lineTo(x, y);
          }
        }
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}