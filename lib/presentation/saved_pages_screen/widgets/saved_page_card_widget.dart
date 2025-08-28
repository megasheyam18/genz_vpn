import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SavedPageCardWidget extends StatelessWidget {
  final Map<String, dynamic> pageData;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback onDelete;

  const SavedPageCardWidget({
    Key? key,
    required this.pageData,
    required this.onTap,
    required this.onLongPress,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final title = pageData['title'] as String? ?? 'Untitled';
    final url = pageData['url'] as String? ?? '';
    final favicon = pageData['favicon'] as String? ?? '';
    final saveDate = pageData['saveDate'] as DateTime? ?? DateTime.now();

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Dismissible(
        key: Key(pageData['id'].toString()),
        direction: DismissDirection.endToStart,
        onDismissed: (direction) => onDelete(),
        background: Container(
          decoration: BoxDecoration(
            color: AppTheme.errorState,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.centerRight,
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: CustomIconWidget(
            iconName: 'delete',
            color: AppTheme.textPrimary,
            size: 6.w,
          ),
        ),
        child: Container(
          constraints: BoxConstraints(minHeight: 20.h, maxHeight: 25.h),
          decoration: BoxDecoration(
            color: AppTheme.secondaryBackgroundDark,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.borderDark, width: 1),
            boxShadow: AppTheme.getCardShadow(isDark: true),
          ),
          child: Padding(
            padding: EdgeInsets.all(3.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Favicon and domain row
                Row(
                  children: [
                    Container(
                      width: 8.w,
                      height: 8.w,
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceAccent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child:
                          favicon.isNotEmpty
                              ? ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: CustomImageWidget(
                                  imageUrl: favicon,
                                  width: 8.w,
                                  height: 8.w,
                                  fit: BoxFit.cover,
                                ),
                              )
                              : Center(
                                child: CustomIconWidget(
                                  iconName: 'language',
                                  color: AppTheme.textSecondary,
                                  size: 4.w,
                                ),
                              ),
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: Text(
                        _extractDomain(url),
                        style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.textSecondary,
                          fontSize: 10.sp,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),

                // Page title
                Expanded(
                  child: Text(
                    title,
                    style: AppTheme.darkTheme.textTheme.titleSmall?.copyWith(
                      color: AppTheme.textPrimary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                SizedBox(height: 1.h),

                // Save date
                Text(
                  _formatDate(saveDate),
                  style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                    fontSize: 9.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _extractDomain(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.host.replaceFirst('www.', '');
    } catch (e) {
      return url.length > 20 ? '${url.substring(0, 20)}...' : url;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
