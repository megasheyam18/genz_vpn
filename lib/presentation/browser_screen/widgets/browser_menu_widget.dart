import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BrowserMenuWidget extends StatelessWidget {
  final bool isIncognito;
  final VoidCallback onNewTab;
  final VoidCallback onNewIncognitoTab;
  final VoidCallback onBookmarks;
  final VoidCallback onHistory;
  final VoidCallback onDownloads;
  final VoidCallback onSettings;
  final VoidCallback onClose;

  const BrowserMenuWidget({
    super.key,
    required this.isIncognito,
    required this.onNewTab,
    required this.onNewIncognitoTab,
    required this.onBookmarks,
    required this.onHistory,
    required this.onDownloads,
    required this.onSettings,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkTheme.colorScheme.shadow,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: EdgeInsets.only(top: 2.h),
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.darkTheme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            SizedBox(height: 3.h),

            // Menu items
            _buildMenuItem(iconName: 'add', title: 'New Tab', onTap: onNewTab),

            _buildMenuItem(
              iconName: 'security',
              title: isIncognito ? 'Exit Incognito Mode' : 'New Incognito Tab',
              onTap: onNewIncognitoTab,
              isIncognito: !isIncognito,
            ),

            Divider(color: AppTheme.darkTheme.colorScheme.outline, height: 3.h),

            _buildMenuItem(
              iconName: 'bookmark',
              title: 'Bookmarks',
              onTap: onBookmarks,
            ),

            _buildMenuItem(
              iconName: 'history',
              title: 'History',
              onTap: onHistory,
            ),

            _buildMenuItem(
              iconName: 'download',
              title: 'Downloads',
              onTap: onDownloads,
            ),

            Divider(color: AppTheme.darkTheme.colorScheme.outline, height: 3.h),

            _buildMenuItem(
              iconName: 'settings',
              title: 'Settings',
              onTap: onSettings,
            ),

            SizedBox(height: 2.h),

            // Close button
            Container(
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onClose,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      AppTheme.darkTheme.colorScheme.surfaceContainerHighest,
                  foregroundColor: AppTheme.darkTheme.colorScheme.onSurface,
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Close Menu',
                  style: AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required String iconName,
    required String title,
    required VoidCallback onTap,
    bool isIncognito = false,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color:
              isIncognito
                  ? AppTheme.darkTheme.colorScheme.primary.withValues(
                    alpha: 0.2,
                  )
                  : AppTheme.darkTheme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: CustomIconWidget(
          iconName: iconName,
          color:
              isIncognito
                  ? AppTheme.darkTheme.colorScheme.primary
                  : AppTheme.darkTheme.colorScheme.onSurface,
          size: 5.w,
        ),
      ),
      title: Text(
        title,
        style: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
          color: AppTheme.darkTheme.colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.5.h),
    );
  }
}
