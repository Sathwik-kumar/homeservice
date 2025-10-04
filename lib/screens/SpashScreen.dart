import 'dart:async';
import 'package:flutter/material.dart';
import 'login.dart';   

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const Spacer(flex: 2),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomPaint(
                size: const Size(200, 150),
                painter: ElssaLogoPainter(),
              ),
              const SizedBox(height: 20),
              const Text(
                'ELSSA',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
          const Spacer(flex: 3),
          const Padding(
            padding: EdgeInsets.only(bottom: 40),
            child: Column(
              children: [
                Text(
                  'Powered by Oyelabs',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'WITH LOVE ',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        letterSpacing: 1,
                      ),
                    ),
                    Text(
                      '💙',
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ElssaLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12;

    // Top triangle (outline only)
    final topTriangle = Path();
    topTriangle.moveTo(size.width * 0.5, size.height * 0.1);
    topTriangle.lineTo(size.width * 0.2, size.height * 0.6);
    topTriangle.lineTo(size.width * 0.55, size.height * 0.48);
    topTriangle.close();
    canvas.drawPath(topTriangle, strokePaint);

    // Top right wing (filled)
    final topWing = Path();
    topWing.moveTo(size.width * 0.53, size.height * 0.35);
    topWing.lineTo(size.width * 0.95, size.height * 0.25);
    topWing.lineTo(size.width * 0.58, size.height * 0.48);
    topWing.close();
    canvas.drawPath(topWing, fillPaint);

    // Bottom triangle (filled)
    final bottomTriangle = Path();
    bottomTriangle.moveTo(size.width * 0.25, size.height * 0.68);
    bottomTriangle.lineTo(size.width * 0.75, size.height * 0.58);
    bottomTriangle.lineTo(size.width * 0.52, size.height * 0.88);
    bottomTriangle.close();
    canvas.drawPath(bottomTriangle, fillPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}