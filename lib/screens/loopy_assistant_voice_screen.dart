import 'dart:async';
import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/custom_button.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_icon_button.dart';

class LoopyAssistantVoiceScreen extends StatefulWidget {
  const LoopyAssistantVoiceScreen({super.key});

  @override
  State<LoopyAssistantVoiceScreen> createState() =>
      _LoopyAssistantVoiceScreenState();
}

class _LoopyAssistantVoiceScreenState extends State<LoopyAssistantVoiceScreen> {
  bool _isCallActive = false;
  int _callDuration = 0;
  late Timer _callTimer;

  @override
  void initState() {
    super.initState();
    _callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_isCallActive) {
        setState(() {
          _callDuration++;
        });
      }
    });
  }

  @override
  void dispose() {
    _callTimer.cancel();
    super.dispose();
  }

  String _formatCallDuration() {
    final minutes = _callDuration ~/ 60;
    final seconds = _callDuration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _startCall() {
    setState(() {
      _isCallActive = true;
      _callDuration = 0;
    });
  }

  void _endCall() {
    setState(() {
      _isCallActive = false;
      _callDuration = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: screenHeight * 0.10,
              left: 0,
              right: 0,
              child: Container(
                width: double.infinity,
                height: screenHeight * 0.45,
                child: Image.asset(
                  'assets/images/Rectangle 3.png',
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Column(
              children: [
                SizedBox(height: screenHeight * 0.03),
                Container(
                  height: screenHeight * 0.48,
                  child: Center(
                    child: Image.asset(
                      _isCallActive
                          ? 'assets/images/image 117.png'
                          : 'assets/images/image 59.png',
                      width: screenWidth * 2,
                      height: screenHeight * 1.8,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                SizedBox(height: screenHeight * 0.1),
                Text(
                  'Loopy',
                  style: AppFonts.H1.copyWith(
                    color: AppColors.blueDark,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: screenHeight * 0.01),
                Text(
                  _isCallActive ? _formatCallDuration() : 'is calling',
                  style: AppFonts.Sub1.copyWith(color: AppColors.greyDarkActive),
                ),
                if (!_isCallActive)
                  SizedBox(height: screenHeight * 0.06),
                if (!_isCallActive)
                  _buildCallInitiationButtons(),
                const Spacer(),
                if (_isCallActive)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.1,
                      vertical: screenHeight * 0.09,
                    ),
                    child: _buildActiveCallButtons(),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildCallInitiationButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomIconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ButtonStyle(
            backgroundColor: AppColors.redNormal,
            hoverBackgroundColor: AppColors.redNormal,
            disabledBackgroundColor: AppColors.redNormal,
            borderColor: AppColors.redNormalActive,
            hoverBorderColor: AppColors.redNormalActive,
            disabledBorderColor: AppColors.redNormalActive,
            textColor: AppColors.greyLight,
            hoverTextColor: AppColors.greyLight,
            disabledTextColor: AppColors.greyLight,
          ),
          icon: Image.asset(
            'assets/icons/call-end.png',
            width: 24,
            height: 24,
            color: AppColors.greyLight,
          ),
        ),
        SizedBox(width: 140),
        CustomIconButton(
          onPressed: _startCall,
          style: ButtonStyle(
            backgroundColor: AppColors.greenNormal,
            hoverBackgroundColor: AppColors.greenNormal,
            disabledBackgroundColor: AppColors.greenNormal,
            borderColor: AppColors.greenNormalActive,
            hoverBorderColor: AppColors.greenNormalActive,
            disabledBorderColor: AppColors.greenNormalActive,
            textColor: AppColors.greyDarker,
            hoverTextColor: AppColors.greyDarker,
            disabledTextColor: AppColors.greyDarker,
          ),
          icon: Image.asset(
            'assets/icons/call-ringing.png',
            width: 24,
            height: 24,
            color: AppColors.greyDarker,
          ),
        ),
      ],
    );
  }
  Widget _buildActiveCallButtons() {
    return Column(
      children: [
        CustomIconButton(
          onPressed: _endCall,
          style: ButtonStyle(
            backgroundColor: AppColors.redNormal,
            hoverBackgroundColor: AppColors.redDark,
            disabledBackgroundColor: AppColors.redLight,
            borderColor: AppColors.redNormalActive,
            hoverBorderColor: AppColors.redDark,
            disabledBorderColor: AppColors.redLight,
            textColor: Colors.white,
            hoverTextColor: Colors.white,
            disabledTextColor: AppColors.greyLight,
          ),
          icon: Image.asset(
            'assets/icons/call-end.png',
            width: 24,
            height: 24,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}