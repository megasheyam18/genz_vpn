import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ConnectionButtonWidget extends StatefulWidget {
  final bool isConnected;
  final VoidCallback onTap;

  const ConnectionButtonWidget({
    Key? key,
    required this.isConnected,
    required this.onTap,
  }) : super(key: key);

  @override
  State<ConnectionButtonWidget> createState() => _ConnectionButtonWidgetState();
}

class _ConnectionButtonWidgetState extends State<ConnectionButtonWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
    _animationController.forward();
    HapticFeedback.mediumImpact();
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _animationController.reverse();
    widget.onTap();
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        child: AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppTheme.getConnectionGradient(
                    isConnected: widget.isConnected,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color:
                          widget.isConnected
                              ? AppTheme.successState.withValues(alpha: 0.3)
                              : AppTheme.accentPrimary.withValues(alpha: 0.3),
                      blurRadius: _isPressed ? 20 : 16,
                      spreadRadius: _isPressed ? 2 : 0,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20.w),
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.2),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomIconWidget(
                              iconName:
                                  widget.isConnected
                                      ? 'shield'
                                      : 'shield_outlined',
                              color:
                                  widget.isConnected
                                      ? AppTheme.primaryBackgroundDark
                                      : AppTheme.primaryBackgroundDark,
                              size: 8.w,
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              widget.isConnected ? 'DISCONNECT' : 'CONNECT',
                              style: AppTheme.darkTheme.textTheme.labelLarge
                                  ?.copyWith(
                                    color: AppTheme.primaryBackgroundDark,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.2,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
