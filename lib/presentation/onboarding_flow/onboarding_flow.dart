import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/navigation_buttons_widget.dart';
import './widgets/onboarding_page_widget.dart';
import './widgets/page_indicator_widget.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({Key? key}) : super(key: key);

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;
  int _currentPage = 0;
  final int _totalPages = 3;

  // Mock onboarding data
  final List<Map<String, dynamic>> onboardingData = [
    {
      "title": "Browse Anonymously",
      "description":
          "Keep your online activity private and secure. Your browsing history, location, and personal data stay protected from prying eyes.",
      "imagePath":
          "https://images.unsplash.com/photo-1555949963-aa79dcee981c?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTl8fHByaXZhY3l8ZW58MHx8MHx8fDA%3D",
    },
    {
      "title": "Access Anywhere",
      "description":
          "Connect to servers worldwide and access content without restrictions. Bypass geo-blocks and enjoy the internet without limits.",
      "imagePath":
          "https://images.unsplash.com/photo-1451187580459-43490279c0fa?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8Z2xvYmFsfGVufDB8fDB8fHww",
    },
    {
      "title": "Safe on Public WiFi",
      "description":
          "Stay secure on public networks. Our military-grade encryption protects your data from hackers and malicious attacks.",
      "imagePath":
          "https://images.unsplash.com/photo-1563013544-824ae1b704d3?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8d2lmaXxlbnwwfHwwfHx8MA%3D%3D",
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      // Haptic feedback for better UX
      HapticFeedback.lightImpact();
    }
  }

  void _skipOnboarding() {
    _navigateToHome();
  }

  void _getStarted() {
    _navigateToHome();
  }

  void _navigateToHome() {
    // Add haptic feedback
    HapticFeedback.mediumImpact();

    // Navigate to home screen
    Navigator.pushReplacementNamed(context, '/home-screen');
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });

    // Light haptic feedback on page change
    HapticFeedback.selectionClick();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button area
            if (_currentPage < _totalPages - 1)
              Padding(
                padding: EdgeInsets.only(top: 2.h, right: 6.w),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _skipOnboarding,
                    style: TextButton.styleFrom(
                      foregroundColor: AppTheme.textSecondary,
                      padding: EdgeInsets.symmetric(
                        horizontal: 4.w,
                        vertical: 1.h,
                      ),
                    ),
                    child: Text(
                      'Skip',
                      style: AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                        color: AppTheme.textSecondary,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ),
              )
            else
              SizedBox(height: 6.h),

            // PageView with onboarding screens
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _totalPages,
                itemBuilder: (context, index) {
                  final data = onboardingData[index];
                  return OnboardingPageWidget(
                    title: data["title"] as String,
                    description: data["description"] as String,
                    imagePath: data["imagePath"] as String,
                    backgroundColor: AppTheme.primaryBackgroundDark,
                  );
                },
              ),
            ),

            // Page indicator
            Padding(
              padding: EdgeInsets.symmetric(vertical: 3.h),
              child: PageIndicatorWidget(
                currentPage: _currentPage,
                totalPages: _totalPages,
              ),
            ),

            // Navigation buttons
            NavigationButtonsWidget(
              currentPage: _currentPage,
              totalPages: _totalPages,
              onNext: _nextPage,
              onSkip: _skipOnboarding,
              onGetStarted: _getStarted,
            ),

            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }
}
