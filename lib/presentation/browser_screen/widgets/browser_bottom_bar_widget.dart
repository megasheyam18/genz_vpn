import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BrowserBottomBarWidget extends StatelessWidget {
  final bool isIncognito;
  final VoidCallback onHome;
  final VoidCallback onBookmarks;
  final VoidCallback onShare;
  final VoidCallback onMenu;
  final VoidCallback onIncognitoToggle;

  const BrowserBottomBarWidget({
    super.key,
    required this.isIncognito,
    required this.onHome,
    required this.onBookmarks,
    required this.onShare,
    required this.onMenu,
    required this.onIncognitoToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 10.h,
      decoration: BoxDecoration(
        color:
            isIncognito
                ? AppTheme.darkTheme.colorScheme.surface.withValues(alpha: 0.9)
                : AppTheme.darkTheme.colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: AppTheme.darkTheme.colorScheme.outline,
            width: 0.5,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Home button
              _buildBottomBarButton(
                iconName: 'home',
                onTap: onHome,
                isActive: false,
              ),

              // Bookmarks button
              _buildBottomBarButton(
                iconName: 'bookmark',
                onTap: onBookmarks,
                isActive: false,
              ),

              // Share button
              _buildBottomBarButton(
                iconName: 'share',
                onTap: onShare,
                isActive: false,
              ),

              // Incognito toggle
              _buildBottomBarButton(
                iconName: 'security',
                onTap: onIncognitoToggle,
                isActive: isIncognito,
              ),

              // Menu button
              _buildBottomBarButton(
                iconName: 'more_vert',
                onTap: onMenu,
                isActive: false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBarButton({
    required String iconName,
    required VoidCallback onTap,
    required bool isActive,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color:
              isActive
                  ? AppTheme.darkTheme.colorScheme.primary.withValues(
                    alpha: 0.2,
                  )
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: CustomIconWidget(
          iconName: iconName,
          color:
              isActive
                  ? AppTheme.darkTheme.colorScheme.primary
                  : AppTheme.darkTheme.colorScheme.onSurface,
          size: 6.w,
        ),
      ),
    );
  }
}
