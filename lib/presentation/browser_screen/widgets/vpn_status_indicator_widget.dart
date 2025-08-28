import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class VpnStatusIndicatorWidget extends StatelessWidget {
  final bool isVpnConnected;
  final String serverLocation;
  final String ipAddress;

  const VpnStatusIndicatorWidget({
    super.key,
    required this.isVpnConnected,
    required this.serverLocation,
    required this.ipAddress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color:
            isVpnConnected
                ? AppTheme.darkTheme.colorScheme.primary.withValues(alpha: 0.1)
                : AppTheme.darkTheme.colorScheme.error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color:
              isVpnConnected
                  ? AppTheme.darkTheme.colorScheme.primary
                  : AppTheme.darkTheme.colorScheme.error,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // VPN status icon
          Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color:
                  isVpnConnected
                      ? AppTheme.darkTheme.colorScheme.primary
                      : AppTheme.darkTheme.colorScheme.error,
              borderRadius: BorderRadius.circular(8),
            ),
            child: CustomIconWidget(
              iconName: isVpnConnected ? 'shield' : 'shield_outlined',
              color: AppTheme.darkTheme.colorScheme.onPrimary,
              size: 4.w,
            ),
          ),

          SizedBox(width: 3.w),

          // VPN status info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isVpnConnected ? 'VPN Connected' : 'VPN Disconnected',
                  style: AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                    color:
                        isVpnConnected
                            ? AppTheme.darkTheme.colorScheme.primary
                            : AppTheme.darkTheme.colorScheme.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (isVpnConnected) ...[
                  SizedBox(height: 0.5.h),
                  Text(
                    '$serverLocation • $ipAddress',
                    style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.darkTheme.colorScheme.onSurface
                          .withValues(alpha: 0.7),
                    ),
                  ),
                ] else ...[
                  SizedBox(height: 0.5.h),
                  Text(
                    'Connect to VPN to browse securely',
                    style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.darkTheme.colorScheme.onSurface
                          .withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Connection indicator
          Container(
            width: 3.w,
            height: 3.w,
            decoration: BoxDecoration(
              color:
                  isVpnConnected
                      ? AppTheme.darkTheme.colorScheme.primary
                      : AppTheme.darkTheme.colorScheme.error,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}
