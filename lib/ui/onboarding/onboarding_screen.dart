import 'package:flutter/material.dart';
import 'package:islami_c16/ui/design.dart';
import 'package:islami_c16/ui/home/HomeScreen.dart';
import 'package:islami_c16/ui/onboarding/widgets/card_of_image_text.dart';
import 'package:islami_c16/ui/onboarding/widgets/indcator_widget.dart';

import '../common/custom_material_navigator.dart';


PageController _pageController = PageController();

int _currentPage = 0;

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF202020),
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.037,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(AppImages.mosqueIslamiLogo),
              Expanded(
                child: PageView(
                  onPageChanged: (value) {
                    setState(() {
                      _currentPage = value;
                    });
                  },
                  controller: _pageController,
                  children: const [
                    CardOfImageText(
                      imagePath: AppImages.onboardingWelcome,
                      textOne: 'Welcome To Islmi App',
                    ),
                    CardOfImageText(
                      imagePath: AppImages.onborardingMosque ,
                      textOne: 'Welcome To Islami',
                      textTwo:
                          'We Are Very Excited To Have You In Our Community',
                    ),
                    CardOfImageText(
                      imagePath: AppImages.onborardingQuran ,
                      textOne: 'Reading the Quran',
                      textTwo: 'Read, and your Lord is the Most Generous',
                    ),
                    CardOfImageText(
                      imagePath: AppImages.onboardingSebha ,
                      textOne: 'Bearish',
                      textTwo: 'Praise the name of your Lord, the Most High',
                    ),
                    CardOfImageText(
                      imagePath: AppImages.onboardingMic,
                      textOne: 'Holy Quran Radio',
                      textTwo:
                          'You can listen to the Holy Quran Radio through the application for free and easily',
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Visibility(
                    visible: _currentPage != 0,
                    maintainSize: true,
                    maintainAnimation: true,
                    maintainState: true,
                    child: TextButton(
                      onPressed: () {
                        if (_currentPage == 0) return;
                        setState(() {
                          _pageController.previousPage(
                            duration: Durations.medium1,
                            curve: Curves.easeIn,
                          );
                        });
                      },
                      child: const Text(
                        'Back',
                        style: TextStyle(
                          color: Color(0xFFE2BE7F),
                          fontFamily: 'Janna',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),

                  IndcatorWidget(activeIndex: _currentPage),

                  TextButton(
                    onPressed: () {
                      if (_currentPage == 4) {
                        Navigator.pushReplacement(
                          context,
                          CustomMaterialNavigator(
                            builder: (context) => HomeScreen(),
                          ),
                        );
                        return;
                      }
                      setState(() {
                        _pageController.nextPage(
                          duration: Durations.medium1,
                          curve: Curves.easeIn,
                        );
                      });
                    },
                    child: Text(
                      _currentPage == 4 ? 'Finsh' : 'next',
                      style: const TextStyle(
                        color: Color(0xFFE2BE7F),
                        fontFamily: 'Janna',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
