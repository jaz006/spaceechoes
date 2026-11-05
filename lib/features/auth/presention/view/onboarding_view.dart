
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spaceechoes/core/utils/app_assets.dart';

class OnboardingModel {
  final String title;
  final String description;
  final String imagePath;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.imagePath,
  });
}

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();

  int _currentPage = 0;

  final List<OnboardingModel> pages = [
    OnboardingModel(
      title: "Discover the Moon",
      description:
          "Explore forgotten lunar missions and uncover the secrets hidden on the Moon.",
      imagePath: AppImages.onboardingmoon,
    ),

    OnboardingModel(
      title: "Become a Mars Explorer",
      description:
          "Join exciting missions, explore the Red Planet, and discover what NASA's rovers found.",
      imagePath: AppImages.onboardingmars,
    ),

    OnboardingModel(
      title: "Beyond the Stars",
      description:
          "Travel through deep space, explore distant worlds, and uncover the mysteries of the universe.",
      imagePath: AppImages.onboardingdeepspace,
    ),
  ];

  bool get isLastPage => _currentPage == pages.length - 1;

  void _goToNext() {
    if (isLastPage) {
      // Navigate to your Welcome or Home screen
      // Navigator.pushReplacement(...);
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skip() {
    _pageController.animateToPage(
      pages.length - 1,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080D25),

      body: SafeArea(
        child: Column(
          children: [

            // Skip Button
            Align(
              alignment: Alignment.topRight,
              child: ifNotLastPage(),
            ),

            // Pages
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,

                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },

                itemBuilder: (context, index) {
                  final page = pages[index];

                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 28.w,
                    ),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        // Space Illustration
                        SizedBox(
                          height: 300.h,
                          width: double.infinity,

                          child: SvgPicture.asset(
                            page.imagePath,
                            fit: BoxFit.contain,
                          ),
                        ),

                        SizedBox(height: 35.h),

                        // Title
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        SizedBox(height: 15.h),

                        // Description
                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15.sp,
                            height: 1.6,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom Navigation
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 24.w,
                vertical: 25.h,
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  // Dots
                  Row(
                    children: List.generate(
                      pages.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),

                        margin: EdgeInsets.only(right: 6.w),

                        height: 8.h,

                        width: _currentPage == index
                            ? 28.w
                            : 8.w,

                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? const Color(0xFF7B61FF)
                              : Colors.white30,

                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),

                  // Next Button
                  ElevatedButton(
                    onPressed: _goToNext,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7B61FF),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 25.w,
                        vertical: 12.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),

                    child: Text(
                      isLastPage ? "Get Started" : "Next",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget ifNotLastPage() {
    if (isLastPage) {
      return const SizedBox(height: 45);
    }

    return TextButton(
      onPressed: _skip,
      child: const Text(
        "Skip",
        style: TextStyle(color: Colors.white70),
      ),
    );
  }
}
