import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ServerListModal extends StatefulWidget {
  final List<Map<String, dynamic>> servers;
  final Map<String, dynamic> selectedServer;
  final Function(Map<String, dynamic>) onServerSelected;

  const ServerListModal({
    Key? key,
    required this.servers,
    required this.selectedServer,
    required this.onServerSelected,
  }) : super(key: key);

  @override
  State<ServerListModal> createState() => _ServerListModalState();
}

class _ServerListModalState extends State<ServerListModal> {
  bool _isRefreshing = false;

  Future<void> _refreshServers() async {
    setState(() => _isRefreshing = true);

    // Simulate server status refresh
    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isRefreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.primaryBackgroundDark,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 12.w,
                  height: 0.5.h,
                  decoration: BoxDecoration(
                    color: AppTheme.textSecondary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Text(
                      'Select Server',
                      style: AppTheme.darkTheme.textTheme.headlineSmall
                          ?.copyWith(
                            color: AppTheme.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: _isRefreshing ? null : _refreshServers,
                      icon: AnimatedRotation(
                        turns: _isRefreshing ? 1 : 0,
                        duration: const Duration(seconds: 1),
                        child: CustomIconWidget(
                          iconName: 'refresh',
                          color: AppTheme.accentPrimary,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _refreshServers,
              color: AppTheme.accentPrimary,
              backgroundColor: AppTheme.surfaceAccent,
              child: ListView.separated(
                padding: EdgeInsets.all(4.w),
                itemCount: widget.servers.length,
                separatorBuilder: (context, index) => SizedBox(height: 1.h),
                itemBuilder: (context, index) {
                  final server = widget.servers[index];
                  final isSelected =
                      server["id"] == widget.selectedServer["id"];

                  return Container(
                    decoration: BoxDecoration(
                      color:
                          isSelected
                              ? AppTheme.accentPrimary.withValues(alpha: 0.1)
                              : AppTheme.surfaceAccent,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color:
                            isSelected
                                ? AppTheme.accentPrimary
                                : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          widget.onServerSelected(server);
                          Navigator.pop(context);
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: EdgeInsets.all(4.w),
                          child: Row(
                            children: [
                              Container(
                                width: 10.w,
                                height: 10.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.shadowDark,
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: CustomImageWidget(
                                    imageUrl: server["flag"] as String,
                                    width: 10.w,
                                    height: 10.w,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(width: 4.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          server["name"] as String,
                                          style: AppTheme
                                              .darkTheme
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color: AppTheme.textPrimary,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                        SizedBox(width: 2.w),
                                        if (server["isPremium"] as bool)
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 2.w,
                                              vertical: 0.5.h,
                                            ),
                                            decoration: BoxDecoration(
                                              color: AppTheme.accentPrimary,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Text(
                                              'PRO',
                                              style: AppTheme
                                                  .darkTheme
                                                  .textTheme
                                                  .labelSmall
                                                  ?.copyWith(
                                                    color:
                                                        AppTheme
                                                            .primaryBackgroundDark,
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 10,
                                                  ),
                                            ),
                                          ),
                                      ],
                                    ),
                                    SizedBox(height: 0.5.h),
                                    Row(
                                      children: [
                                        _buildConnectionBars(
                                          server["strength"] as int,
                                        ),
                                        SizedBox(width: 2.w),
                                        Text(
                                          "${server["latency"]}ms",
                                          style: AppTheme
                                              .darkTheme
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                color: _getLatencyColor(
                                                  server["latency"] as int,
                                                ),
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              if (isSelected)
                                Container(
                                  padding: EdgeInsets.all(1.w),
                                  decoration: BoxDecoration(
                                    color: AppTheme.accentPrimary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: CustomIconWidget(
                                    iconName: 'check',
                                    color: AppTheme.primaryBackgroundDark,
                                    size: 16,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConnectionBars(int strength) {
    return Row(
      children: List.generate(4, (index) {
        final isActive = index < strength;
        return Container(
          margin: EdgeInsets.only(right: 1.w),
          width: 1.w,
          height: (index + 1) * 0.8.h,
          decoration: BoxDecoration(
            color:
                isActive
                    ? _getStrengthColor(strength)
                    : AppTheme.textSecondary.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(1),
          ),
        );
      }),
    );
  }

  Color _getLatencyColor(int latency) {
    if (latency < 50) return AppTheme.successState;
    if (latency < 100) return AppTheme.warningState;
    return AppTheme.errorState;
  }

  Color _getStrengthColor(int strength) {
    if (strength >= 3) return AppTheme.successState;
    if (strength >= 2) return AppTheme.warningState;
    return AppTheme.errorState;
  }
}
