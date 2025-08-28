import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BrowserToolbarWidget extends StatelessWidget {
  final String currentUrl;
  final bool isLoading;
  final bool canGoBack;
  final bool canGoForward;
  final int tabCount;
  final VoidCallback onBack;
  final VoidCallback onForward;
  final VoidCallback onRefresh;
  final VoidCallback onTabSwitcher;
  final Function(String) onUrlSubmitted;

  const BrowserToolbarWidget({
    super.key,
    required this.currentUrl,
    required this.isLoading,
    required this.canGoBack,
    required this.canGoForward,
    required this.tabCount,
    required this.onBack,
    required this.onForward,
    required this.onRefresh,
    required this.onTabSwitcher,
    required this.onUrlSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 12.h,
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkTheme.colorScheme.shadow,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          child: Column(
            children: [
              // Navigation controls row
              Row(
                children: [
                  // Back button
                  GestureDetector(
                    onTap: canGoBack ? onBack : null,
                    child: Container(
                      padding: EdgeInsets.all(2.w),
                      decoration: BoxDecoration(
                        color:
                            canGoBack
                                ? AppTheme.darkTheme.colorScheme.surface
                                : AppTheme.darkTheme.colorScheme.surface
                                    .withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: CustomIconWidget(
                        iconName: 'arrow_back_ios',
                        color:
                            canGoBack
                                ? AppTheme.darkTheme.colorScheme.onSurface
                                : AppTheme.darkTheme.colorScheme.onSurface
                                    .withValues(alpha: 0.5),
                        size: 5.w,
                      ),
                    ),
                  ),
                  SizedBox(width: 2.w),

                  // Forward button
                  GestureDetector(
                    onTap: canGoForward ? onForward : null,
                    child: Container(
                      padding: EdgeInsets.all(2.w),
                      decoration: BoxDecoration(
                        color:
                            canGoForward
                                ? AppTheme.darkTheme.colorScheme.surface
                                : AppTheme.darkTheme.colorScheme.surface
                                    .withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: CustomIconWidget(
                        iconName: 'arrow_forward_ios',
                        color:
                            canGoForward
                                ? AppTheme.darkTheme.colorScheme.onSurface
                                : AppTheme.darkTheme.colorScheme.onSurface
                                    .withValues(alpha: 0.5),
                        size: 5.w,
                      ),
                    ),
                  ),
                  SizedBox(width: 2.w),

                  // Refresh button
                  GestureDetector(
                    onTap: onRefresh,
                    child: Container(
                      padding: EdgeInsets.all(2.w),
                      decoration: BoxDecoration(
                        color: AppTheme.darkTheme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child:
                          isLoading
                              ? SizedBox(
                                width: 5.w,
                                height: 5.w,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppTheme.darkTheme.colorScheme.primary,
                                  ),
                                ),
                              )
                              : CustomIconWidget(
                                iconName: 'refresh',
                                color: AppTheme.darkTheme.colorScheme.onSurface,
                                size: 5.w,
                              ),
                    ),
                  ),

                  const Spacer(),

                  // Tab switcher
                  GestureDetector(
                    onTap: onTabSwitcher,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 3.w,
                        vertical: 2.w,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.darkTheme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppTheme.darkTheme.colorScheme.outline,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomIconWidget(
                            iconName: 'tab',
                            color: AppTheme.darkTheme.colorScheme.onSurface,
                            size: 4.w,
                          ),
                          SizedBox(width: 1.w),
                          Text(
                            '$tabCount',
                            style: AppTheme.darkTheme.textTheme.labelMedium
                                ?.copyWith(
                                  color:
                                      AppTheme.darkTheme.colorScheme.onSurface,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 1.h),

              // Address bar
              Container(
                height: 6.h,
                decoration: BoxDecoration(
                  color: AppTheme.darkTheme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppTheme.darkTheme.colorScheme.outline,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    // HTTPS lock indicator
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 3.w),
                      child: CustomIconWidget(
                        iconName:
                            currentUrl.startsWith('https://')
                                ? 'lock'
                                : 'lock_open',
                        color:
                            currentUrl.startsWith('https://')
                                ? AppTheme.darkTheme.colorScheme.primary
                                : AppTheme.darkTheme.colorScheme.error,
                        size: 4.w,
                      ),
                    ),

                    // URL input field
                    Expanded(
                      child: TextField(
                        controller: TextEditingController(text: currentUrl),
                        style: AppTheme.darkTheme.textTheme.bodyMedium
                            ?.copyWith(
                              color: AppTheme.darkTheme.colorScheme.onSurface,
                            ),
                        decoration: InputDecoration(
                          hintText: 'Search or enter website URL',
                          hintStyle: AppTheme.darkTheme.textTheme.bodyMedium
                              ?.copyWith(
                                color: AppTheme.darkTheme.colorScheme.onSurface
                                    .withValues(alpha: 0.6),
                              ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 2.h),
                        ),
                        onSubmitted: onUrlSubmitted,
                      ),
                    ),

                    // Clear/Go button
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2.w),
                      child: CustomIconWidget(
                        iconName: 'search',
                        color: AppTheme.darkTheme.colorScheme.primary,
                        size: 5.w,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
