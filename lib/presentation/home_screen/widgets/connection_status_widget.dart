import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ConnectionStatusWidget extends StatelessWidget {
  final bool isConnected;
  final Map<String, dynamic> connectionInfo;
  final bool killSwitchEnabled;
  final ValueChanged<bool> onKillSwitchToggle;

  const ConnectionStatusWidget({
    Key? key,
    required this.isConnected,
    required this.connectionInfo,
    required this.killSwitchEnabled,
    required this.onKillSwitchToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppTheme.getCardShadow(isDark: true),
        border: Border.all(
          color:
              isConnected
                  ? AppTheme.successState.withValues(alpha: 0.3)
                  : AppTheme.borderDark,
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(2.w),
                  decoration: BoxDecoration(
                    color:
                        isConnected
                            ? AppTheme.successState.withValues(alpha: 0.2)
                            : AppTheme.textSecondary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: CustomIconWidget(
                    iconName: isConnected ? 'wifi_protected_setup' : 'wifi_off',
                    color:
                        isConnected
                            ? AppTheme.successState
                            : AppTheme.textSecondary,
                    size: 20,
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isConnected ? 'Connected' : 'Disconnected',
                        style: AppTheme.darkTheme.textTheme.titleMedium
                            ?.copyWith(
                              color:
                                  isConnected
                                      ? AppTheme.successState
                                      : AppTheme.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      if (isConnected) ...[
                        SizedBox(height: 0.5.h),
                        Text(
                          'Protected & Secure',
                          style: AppTheme.darkTheme.textTheme.bodySmall
                              ?.copyWith(color: AppTheme.textSecondary),
                        ),
                      ],
                    ],
                  ),
                ),
                if (isConnected)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 2.w,
                      vertical: 1.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.successState.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      connectionInfo["connectionTime"] as String,
                      style: AppTheme.getMonospaceStyle(
                        isDark: true,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ).copyWith(color: AppTheme.successState),
                    ),
                  ),
              ],
            ),
            if (isConnected) ...[
              SizedBox(height: 3.h),
              _buildInfoRow(
                'IP Address',
                connectionInfo["ipAddress"] as String,
                'public',
              ),
              SizedBox(height: 2.h),
              _buildInfoRow(
                'Server Location',
                connectionInfo["serverLocation"] as String,
                'location_on',
              ),
              SizedBox(height: 2.h),
              _buildInfoRow(
                'Latency',
                "${connectionInfo["latency"]}ms",
                'speed',
              ),
              SizedBox(height: 3.h),
              Container(
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceAccent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'security',
                      color: AppTheme.warningState,
                      size: 20,
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Kill Switch',
                            style: AppTheme.darkTheme.textTheme.titleSmall
                                ?.copyWith(
                                  color: AppTheme.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          Text(
                            'Block traffic if VPN disconnects',
                            style: AppTheme.darkTheme.textTheme.bodySmall
                                ?.copyWith(color: AppTheme.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: killSwitchEnabled,
                      onChanged: onKillSwitchToggle,
                      activeColor: AppTheme.accentPrimary,
                      activeTrackColor: AppTheme.accentPrimary.withValues(
                        alpha: 0.3,
                      ),
                      inactiveThumbColor: AppTheme.textSecondary,
                      inactiveTrackColor: AppTheme.surfaceAccent,
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, String iconName) {
    return Row(
      children: [
        CustomIconWidget(
          iconName: iconName,
          color: AppTheme.textSecondary,
          size: 18,
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
              Text(
                value,
                style: AppTheme.getMonospaceStyle(
                  isDark: true,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ).copyWith(color: AppTheme.textPrimary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
