import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/app_export.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late VpnService _vpnService;
  VpnServer? _selectedServer;

  @override
  void initState() {
    super.initState();
    _vpnService = VpnService();
    _vpnService.initialize();
    _selectedServer = VpnService.availableServers.first;
    
    // Listen to VPN service changes
    _vpnService.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _vpnService.removeListener(() {});
    super.dispose();
  }

  void _toggleConnection() async {
    if (_vpnService.isConnecting) return;
    
    HapticFeedback.heavyImpact();
    
    final success = await _vpnService.toggleConnection(server: _selectedServer);
    
    if (success) {
      HapticFeedback.lightImpact();
    }
  }

  void _showServerSelection() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.secondaryBackgroundDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.textSecondary,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            SizedBox(height: 3.h),
            
            // Title
            Text(
              'Select Server Location',
              style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 3.h),
            
            // Server list
            ...VpnService.availableServers.map((server) => 
              ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 4.w,
                  vertical: 1.h,
                ),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: CachedNetworkImage(
                    imageUrl: server.flagUrl,
                    width: 8.w,
                    height: 6.w,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      width: 8.w,
                      height: 6.w,
                      color: AppTheme.surfaceAccent,
                    ),
                    errorWidget: (context, url, error) => Container(
                      width: 8.w,
                      height: 6.w,
                      color: AppTheme.surfaceAccent,
                      child: Icon(
                        Icons.flag,
                        color: AppTheme.textSecondary,
                        size: 4.w,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  server.country,
                  style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: _selectedServer?.countryCode == server.countryCode
                    ? Icon(
                        Icons.check_circle,
                        color: AppTheme.accentPrimary,
                        size: 6.w,
                      )
                    : null,
                onTap: () {
                  setState(() {
                    _selectedServer = server;
                  });
                  Navigator.pop(context);
                },
              ),
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vpnInfo = _vpnService.connectionInfo;
    
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            children: [
              SizedBox(height: 2.h),
              
              // App Header with Logo
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: AppTheme.accentPrimary.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.shield,
                      color: AppTheme.accentPrimary,
                      size: 8.w,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    'GenZ VPN',
                    style: AppTheme.darkTheme.textTheme.headlineMedium?.copyWith(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  // VPN Status Indicator
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 3.w,
                      vertical: 1.h,
                    ),
                    decoration: BoxDecoration(
                      color: _vpnService.isConnected
                          ? AppTheme.successState.withValues(alpha: 0.2)
                          : AppTheme.textSecondary.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _vpnService.isConnected
                            ? AppTheme.successState
                            : AppTheme.textSecondary,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 2.w,
                          height: 2.w,
                          decoration: BoxDecoration(
                            color: _vpnService.isConnected
                                ? AppTheme.successState
                                : AppTheme.textSecondary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          _vpnService.isConnected ? 'SECURE' : 'UNSECURE',
                          style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                            color: _vpnService.isConnected
                                ? AppTheme.successState
                                : AppTheme.textSecondary,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 6.h),
              
              // Country Selection Dropdown
              InkWell(
                onTap: _showServerSelection,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: AppTheme.secondaryBackgroundDark,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppTheme.borderDark,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Flag
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: CachedNetworkImage(
                          imageUrl: _selectedServer?.flagUrl ?? '',
                          width: 10.w,
                          height: 7.w,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            width: 10.w,
                            height: 7.w,
                            color: AppTheme.surfaceAccent,
                            child: Icon(
                              Icons.flag,
                              color: AppTheme.textSecondary,
                              size: 5.w,
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            width: 10.w,
                            height: 7.w,
                            color: AppTheme.surfaceAccent,
                            child: Icon(
                              Icons.flag,
                              color: AppTheme.textSecondary,
                              size: 5.w,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      // Country Name
                      Expanded(
                        child: Text(
                          _selectedServer?.country ?? 'Select Country',
                          style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                            color: AppTheme.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      // Dropdown Arrow
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: AppTheme.textSecondary,
                        size: 6.w,
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: 8.h),
              
              // Large Connect/Disconnect Button
              GestureDetector(
                onTap: _toggleConnection,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 50.w,
                  height: 50.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: _vpnService.isConnected
                        ? const LinearGradient(
                            colors: [AppTheme.successState, Color(0xFF66BB6A)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : const LinearGradient(
                            colors: [AppTheme.accentPrimary, AppTheme.accentSecondary],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                    boxShadow: [
                      BoxShadow(
                        color: (_vpnService.isConnected
                                ? AppTheme.successState
                                : AppTheme.accentPrimary)
                            .withValues(alpha: 0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.3),
                        width: 3,
                      ),
                    ),
                    child: Center(
                      child: _vpnService.isConnecting
                          ? SizedBox(
                              width: 12.w,
                              height: 12.w,
                              child: const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            )
                          : Icon(
                              _vpnService.isConnected ? Icons.stop : Icons.play_arrow,
                              color: Colors.white,
                              size: 15.w,
                            ),
                    ),
                  ),
                ),
              ),
              
              SizedBox(height: 4.h),
              
              // Status Text
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  _vpnService.getStatusText(),
                  key: ValueKey(_vpnService.getStatusText()),
                  style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                    color: _vpnService.isConnected
                        ? AppTheme.successState
                        : _vpnService.isConnecting
                            ? AppTheme.accentPrimary
                            : AppTheme.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              
              SizedBox(height: 6.h),
              
              // Connection Info Card
              if (_vpnService.isConnected) ...[  // Fixed syntax error with proper spread operator
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: AppTheme.secondaryBackgroundDark,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppTheme.successState.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      // IP Address
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Public IP:',
                            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          Text(
                            vpnInfo.publicIp ?? 'Fetching...',
                            style: AppTheme.getMonospaceStyle(
                              isDark: true,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ).copyWith(
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 2.h),
                      
                      // Country
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Location:',
                            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          Text(
                            vpnInfo.country ?? 'Unknown',
                            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 2.h),
                      
                      // Connection Duration
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Duration:',
                            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          Text(
                            _vpnService.getFormattedDuration(),
                            style: AppTheme.getMonospaceStyle(
                              isDark: true,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ).copyWith(
                              color: AppTheme.successState,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              
              const Spacer(),
              
              // Bottom Navigation Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (_vpnService.isConnected) {
                          Navigator.pushNamed(context, '/browser-screen');
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text(
                                'Connect to VPN first to access secure browser',
                              ),
                              backgroundColor: AppTheme.warningState,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                        }
                      },
                      icon: Icon(
                        Icons.language,
                        color: _vpnService.isConnected
                            ? AppTheme.primaryBackgroundDark
                            : AppTheme.textSecondary,
                      ),
                      label: Text(
                        'Browser',
                        style: TextStyle(
                          color: _vpnService.isConnected
                              ? AppTheme.primaryBackgroundDark
                              : AppTheme.textSecondary,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _vpnService.isConnected
                            ? AppTheme.accentPrimary
                            : AppTheme.surfaceAccent,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                      ),
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pushNamed(context, '/settings-screen'),
                      icon: const Icon(Icons.settings),
                      label: const Text('Settings'),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                      ),
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 2.h),
            ],
          ),
        ),
      ),
    );
  }
}
