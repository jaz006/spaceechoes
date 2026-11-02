import 'package:flutter/material.dart';
import 'package:spaceechoes/core/helper/mynavigator.dart';
import 'package:spaceechoes/core/utils/app_assets.dart';
import 'package:spaceechoes/core/utils/app_colors.dart';
import 'package:spaceechoes/features/auth/presention/view/onboarding_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashView> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      MyNavigator.goTo(context, toPage: OnboardingView(), type: NavigatorType.pushReplacement);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  body: SizedBox.expand(
    child: Image.asset(
      AppImages.splash,
      fit: BoxFit.cover,
    ),
  ),
);
  }
}