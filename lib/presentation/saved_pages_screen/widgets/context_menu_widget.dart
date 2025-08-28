import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ContextMenuWidget extends StatelessWidget {
  final Map<String, dynamic> pageData;
  final VoidCallback onOpen;
  final VoidCallback onOpenNewTab;
  final VoidCallback onEdit;
  final VoidCallback onShare;
  final VoidCallback onDelete;
  final VoidCallback onDismiss;

  const ContextMenuWidget({
    Key? key,
    required this.pageData,
    required this.onOpen,
    required this.onOpenNewTab,
    required this.onEdit,
    required this.onShare,
    required this.onDelete,
    required this.onDismiss,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onDismiss,
      child: Container(
        color: Colors.black.withValues(alpha: 0.5),
        child: Center(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 8.w),
            decoration: BoxDecoration(
              color: AppTheme.secondaryBackgroundDark,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderDark, width: 1),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.shadowDark,
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header with page info
                Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: AppTheme.borderDark, width: 1),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 10.w,
                        height: 10.w,
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceAccent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child:
                            pageData['favicon'] != null &&
                                    (pageData['favicon'] as String).isNotEmpty
                                ? ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: CustomImageWidget(
                                    imageUrl: pageData['favicon'] as String,
                                    width: 10.w,
                                    height: 10.w,
                                    fit: BoxFit.cover,
                                  ),
                                )
                                : Center(
                                  child: CustomIconWidget(
                                    iconName: 'language',
                                    color: AppTheme.textSecondary,
                                    size: 5.w,
                                  ),
                                ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pageData['title'] as String? ?? 'Untitled',
                              style: AppTheme.darkTheme.textTheme.titleSmall
                                  ?.copyWith(
                                    color: AppTheme.textPrimary,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 0.5.h),
                            Text(
                              _extractDomain(pageData['url'] as String? ?? ''),
                              style: AppTheme.darkTheme.textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppTheme.textSecondary,
                                    fontSize: 10.sp,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Menu options
                _buildMenuOption(
                  icon: 'open_in_browser',
                  title: 'Open',
                  onTap: onOpen,
                ),
                _buildMenuOption(
                  icon: 'tab',
                  title: 'Open in New Tab',
                  onTap: onOpenNewTab,
                ),
                _buildMenuOption(icon: 'edit', title: 'Edit', onTap: onEdit),
                _buildMenuOption(icon: 'share', title: 'Share', onTap: onShare),
                _buildMenuOption(
                  icon: 'delete',
                  title: 'Delete',
                  onTap: onDelete,
                  isDestructive: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuOption({
    required String icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: icon,
              color:
                  isDestructive ? AppTheme.errorState : AppTheme.textSecondary,
              size: 5.w,
            ),
            SizedBox(width: 4.w),
            Text(
              title,
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color:
                    isDestructive ? AppTheme.errorState : AppTheme.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _extractDomain(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.host.replaceFirst('www.', '');
    } catch (e) {
      return url.length > 30 ? '${url.substring(0, 30)}...' : url;
    }
  }
}
