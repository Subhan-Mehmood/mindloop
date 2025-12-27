import 'package:flutter/material.dart' hide ButtonStyle;
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/app_routes.dart';
import '../constants/custom_button.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    const SizedBox(height: 160),
                    Container(
                      width: 227,
                      height: 78,
                      child: Text(
                        'You are off to a great start!',
                        style: AppFonts.H1.copyWith(color: AppColors.blueDark),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 80),
                    Align(
                      alignment: Alignment.centerRight,
                      child: CustomButton(
                        text: 'Lets Go!',
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.confirmationcoursegenerated);
                        },
                        style: ButtonStyle (
                          backgroundColor: AppColors.blueNormal,
                          hoverBackgroundColor: AppColors.blueNormal,
                          disabledBackgroundColor: AppColors.blueNormal,
                          borderColor: AppColors.blueNormalActive,
                          hoverBorderColor: AppColors.blueNormalActive,
                          disabledBorderColor: AppColors.blueNormalActive,
                          textColor: AppColors.greyDarker,
                          hoverTextColor: AppColors.greyDarker,
                          disabledTextColor: AppColors.greyDarker,
                        ),
                        trailingIcon: Image.asset(
                          'assets/icons/Icons-arrow-right.png',
                          width: 24,
                          height: 24,
                          color: AppColors.greyDarker,
                        ),
                        width: 121,
                        height: 40,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: 458,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Image.asset(
                  'assets/images/image 44.png', // Add your loopy success image
                  width: MediaQuery.of(context).size.width * 1, // Responsive width
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}