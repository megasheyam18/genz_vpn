import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ServerSelectionWidget extends StatelessWidget {
  final Map<String, dynamic> selectedServer;
  final VoidCallback onTap;

  const ServerSelectionWidget({
    Key? key,
    required this.selectedServer,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppTheme.getCardShadow(isDark: true),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            child: Row(
              children: [
                Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.shadowDark,
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: CustomImageWidget(
                      imageUrl: selectedServer["flag"] as String,
                      width: 8.w,
                      height: 8.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        selectedServer["name"] as String,
                        style: AppTheme.darkTheme.textTheme.titleMedium
                            ?.copyWith(
                              color: AppTheme.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 0.5.h),
                      Row(
                        children: [
                          CustomIconWidget(
                            iconName: 'signal_cellular_alt',
                            color: _getLatencyColor(
                              selectedServer["latency"] as int,
                            ),
                            size: 16,
                          ),
                          SizedBox(width: 1.w),
                          Text(
                            "${selectedServer["latency"]}ms",
                            style: AppTheme.darkTheme.textTheme.bodySmall
                                ?.copyWith(
                                  color: _getLatencyColor(
                                    selectedServer["latency"] as int,
                                  ),
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                CustomIconWidget(
                  iconName: 'keyboard_arrow_down',
                  color: AppTheme.textSecondary,
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getLatencyColor(int latency) {
    if (latency < 50) return AppTheme.successState;
    if (latency < 100) return AppTheme.warningState;
    return AppTheme.errorState;
  }
}
