import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class TabSwitcherWidget extends StatelessWidget {
  final List<Map<String, dynamic>> tabs;
  final int currentTabIndex;
  final Function(int) onTabSelected;
  final Function(int) onTabClosed;
  final VoidCallback onNewTab;
  final VoidCallback onClose;

  const TabSwitcherWidget({
    super.key,
    required this.tabs,
    required this.currentTabIndex,
    required this.onTabSelected,
    required this.onTabClosed,
    required this.onNewTab,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.darkTheme.colorScheme.surface,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${tabs.length} ${tabs.length == 1 ? 'Tab' : 'Tabs'}',
                    style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                      color: AppTheme.darkTheme.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GestureDetector(
                    onTap: onClose,
                    child: Container(
                      padding: EdgeInsets.all(2.w),
                      decoration: BoxDecoration(
                        color:
                            AppTheme
                                .darkTheme
                                .colorScheme
                                .surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: CustomIconWidget(
                        iconName: 'close',
                        color: AppTheme.darkTheme.colorScheme.onSurface,
                        size: 5.w,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Tab grid
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 3.w,
                    mainAxisSpacing: 2.h,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: tabs.length,
                  itemBuilder: (context, index) {
                    final tab = tabs[index];
                    final isCurrentTab = index == currentTabIndex;

                    return GestureDetector(
                      onTap: () => onTabSelected(index),
                      child: Container(
                        decoration: BoxDecoration(
                          color:
                              AppTheme
                                  .darkTheme
                                  .colorScheme
                                  .surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                          border:
                              isCurrentTab
                                  ? Border.all(
                                    color:
                                        AppTheme.darkTheme.colorScheme.primary,
                                    width: 2,
                                  )
                                  : null,
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.darkTheme.colorScheme.shadow,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Tab header with close button
                            Container(
                              padding: EdgeInsets.all(2.w),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // Favicon placeholder
                                  Container(
                                    width: 6.w,
                                    height: 6.w,
                                    decoration: BoxDecoration(
                                      color:
                                          AppTheme
                                              .darkTheme
                                              .colorScheme
                                              .primary,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: CustomIconWidget(
                                      iconName: 'public',
                                      color:
                                          AppTheme
                                              .darkTheme
                                              .colorScheme
                                              .onPrimary,
                                      size: 4.w,
                                    ),
                                  ),

                                  // Close button
                                  GestureDetector(
                                    onTap: () => onTabClosed(index),
                                    child: Container(
                                      padding: EdgeInsets.all(1.w),
                                      decoration: BoxDecoration(
                                        color: AppTheme
                                            .darkTheme
                                            .colorScheme
                                            .error
                                            .withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: CustomIconWidget(
                                        iconName: 'close',
                                        color:
                                            AppTheme
                                                .darkTheme
                                                .colorScheme
                                                .error,
                                        size: 3.w,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Tab preview (placeholder)
                            Expanded(
                              child: Container(
                                margin: EdgeInsets.symmetric(horizontal: 2.w),
                                decoration: BoxDecoration(
                                  color: AppTheme.darkTheme.colorScheme.surface,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CustomIconWidget(
                                        iconName: 'web',
                                        color: AppTheme
                                            .darkTheme
                                            .colorScheme
                                            .onSurface
                                            .withValues(alpha: 0.5),
                                        size: 8.w,
                                      ),
                                      SizedBox(height: 1.h),
                                      Text(
                                        tab['title'] as String? ?? 'New Tab',
                                        style: AppTheme
                                            .darkTheme
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: AppTheme
                                                  .darkTheme
                                                  .colorScheme
                                                  .onSurface
                                                  .withValues(alpha: 0.7),
                                            ),
                                        textAlign: TextAlign.center,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            // Tab URL
                            Container(
                              padding: EdgeInsets.all(2.w),
                              child: Text(
                                tab['url'] as String? ?? 'about:blank',
                                style: AppTheme.darkTheme.textTheme.bodySmall
                                    ?.copyWith(
                                      color: AppTheme
                                          .darkTheme
                                          .colorScheme
                                          .onSurface
                                          .withValues(alpha: 0.6),
                                    ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // New tab button
            Container(
              padding: EdgeInsets.all(4.w),
              child: FloatingActionButton(
                onPressed: onNewTab,
                backgroundColor: AppTheme.darkTheme.colorScheme.primary,
                child: CustomIconWidget(
                  iconName: 'add',
                  color: AppTheme.darkTheme.colorScheme.onPrimary,
                  size: 6.w,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
