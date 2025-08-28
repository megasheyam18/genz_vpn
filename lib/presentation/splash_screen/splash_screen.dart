import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/app_title_widget.dart';
import './widgets/loading_indicator_widget.dart';
import './widgets/logo_animation_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _backgroundController;
  late Animation<Color?> _backgroundAnimation;

  double _loadingProgress = 0.0;
  String _loadingText = 'Initializing VPN Services...';
  bool _showTitle = false;
  bool _isFirstTime = true;

  final List<String> _loadingSteps = [
    'Initializing VPN Services...',
    'Loading WireGuard Configuration...',
    'Checking Server Availability...',
    'Verifying VPN Permissions...',
    'Preparing Secure Connection...',
    'Ready to Connect!',
  ];

  @override
  void initState() {
    super.initState();
    _initializeBackground();
    _hideSystemUI();
    _startInitialization();
  }

  void _initializeBackground() {
    _backgroundController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _backgroundAnimation = ColorTween(
      begin: AppTheme.primaryBackgroundDark.withValues(alpha: 0.8),
      end: AppTheme.primaryBackgroundDark,
    ).animate(
      CurvedAnimation(parent: _backgroundController, curve: Curves.easeInOut),
    );

    _backgroundController.forward();
  }

  void _hideSystemUI() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
      overlays: [],
    );
  }

  void _restoreSystemUI() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
      overlays: SystemUiOverlay.values,
    );
  }

  Future<void> _startInitialization() async {
    // Show logo first
    await Future.delayed(const Duration(milliseconds: 500));

    // Start loading process
    for (int i = 0; i < _loadingSteps.length; i++) {
      if (mounted) {
        setState(() {
          _loadingText = _loadingSteps[i];
          _loadingProgress = (i + 1) / _loadingSteps.length;
        });
      }

      // Simulate initialization tasks
      await _performInitializationStep(i);
      await Future.delayed(Duration(milliseconds: i == 0 ? 800 : 600));
    }

    // Show app title
    if (mounted) {
      setState(() {
        _showTitle = true;
      });
    }

    // Wait for title animation and navigate
    await Future.delayed(const Duration(milliseconds: 1200));
    _navigateToNextScreen();
  }

  Future<void> _performInitializationStep(int step) async {
    switch (step) {
      case 0:
        // Initialize VPN services
        await _initializeVPNServices();
        break;
      case 1:
        // Load WireGuard configuration
        await _loadWireGuardConfig();
        break;
      case 2:
        // Check server availability
        await _checkServerAvailability();
        break;
      case 3:
        // Verify VPN permissions
        await _verifyVPNPermissions();
        break;
      case 4:
        // Prepare secure connection
        await _prepareSecureConnection();
        break;
      case 5:
        // Final setup
        await _finalizeSetup();
        break;
    }
  }

  Future<void> _initializeVPNServices() async {
    // Simulate VPN service initialization
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> _loadWireGuardConfig() async {
    // Simulate loading configuration files from assets/configs/
    await Future.delayed(const Duration(milliseconds: 400));
  }

  Future<void> _checkServerAvailability() async {
    // Simulate server availability check
    await Future.delayed(const Duration(milliseconds: 350));
  }

  Future<void> _verifyVPNPermissions() async {
    // Simulate permission verification
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> _prepareSecureConnection() async {
    // Simulate connection preparation
    await Future.delayed(const Duration(milliseconds: 400));
  }

  Future<void> _finalizeSetup() async {
    // Simulate final setup steps
    await Future.delayed(const Duration(milliseconds: 200));
  }

  void _navigateToNextScreen() {
    _restoreSystemUI();

    if (_isFirstTime) {
      Navigator.pushReplacementNamed(context, '/onboarding-flow');
    } else {
      Navigator.pushReplacementNamed(context, '/home-screen');
    }
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    _restoreSystemUI();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _backgroundAnimation.value ?? AppTheme.primaryBackgroundDark,
                  AppTheme.secondaryBackgroundDark.withValues(alpha: 0.8),
                  AppTheme.primaryBackgroundDark,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Top spacer
                  SizedBox(height: 15.h),

                  // Logo animation
                  LogoAnimationWidget(
                    onAnimationComplete: () {
                      // Logo animation completed
                    },
                  ),

                  SizedBox(height: 4.h),

                  // App title (appears after logo)
                  AppTitleWidget(isVisible: _showTitle),

                  // Flexible spacer
                  const Spacer(),

                  // Loading indicator
                  LoadingIndicatorWidget(
                    loadingText: _loadingText,
                    progress: _loadingProgress,
                  ),

                  SizedBox(height: 8.h),

                  // Bottom branding
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    child: Column(
                      children: [
                        Text(
                          'Powered by WireGuard',
                          style: AppTheme.darkTheme.textTheme.labelSmall
                              ?.copyWith(
                                color: AppTheme.textSecondary.withValues(
                                  alpha: 0.6,
                                ),
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                        SizedBox(height: 0.5.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomIconWidget(
                              iconName: 'shield',
                              color: AppTheme.accentPrimary.withValues(
                                alpha: 0.7,
                              ),
                              size: 3.w,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              'Military-Grade Encryption',
                              style: AppTheme.darkTheme.textTheme.labelSmall
                                  ?.copyWith(
                                    color: AppTheme.textSecondary.withValues(
                                      alpha: 0.6,
                                    ),
                                    fontSize: 9.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 4.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
