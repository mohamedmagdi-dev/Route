import 'dart:async';

import 'package:flutter/material.dart';
import 'package:islami_c16/ui/home/HomeScreen.dart';
import 'package:islami_c16/ui/onboarding/onboarding_screen.dart';

import 'common/custom_material_navigator.dart';
import 'design.dart';



class SplashScreen extends StatelessWidget {
  static const String routeName = 'splash_screen';
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    timerToNavigator(context);
    return Material(
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration:  BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.splashBackground),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            right: MediaQuery.of(context).size.width * 0.030,
            child: Image.asset(
              AppImages.splashGolw,
              width: 88,
              height: 313,
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: MediaQuery.of(context).size.height * 0.061,
            child: Image.asset(
              AppImages.splashMosque,
              width: 291,
              height: 157,
            ),
          ),
          Positioned(
            left: 0,
            top: MediaQuery.of(context).size.height * 0.229,
            child: Image.asset(
              AppImages.splashLeftShape,
              width: 87,
              height: 187,
            ),
          ),
          Positioned.fill(
            child: Image.asset(AppImages.splashCenterLogo),
          ),
          Positioned(
            right: 0,
            bottom: MediaQuery.of(context).size.height * 0.120,
            child: Image.asset(
              AppImages.splashRightShape,
              width: 87,
              height: 187,
            ),
          ),
          Positioned(
            bottom: MediaQuery.of(context).size.height * 0.034,
            right: 0,
            left: 0,
            child: Column(
              children: [
                Image.asset(AppImages.routeLogo),
                 Text(
                  'Supervised by Mohamed Nabil',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: AppColors.gold ,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void timerToNavigator(BuildContext context) {
    Timer.periodic(const Duration(seconds: 2), (timer) {
      Navigator.pushReplacement(
        context,
        CustomMaterialNavigator(builder: (context) =>  OnboardingScreen()),
      );
    });
  }
}
