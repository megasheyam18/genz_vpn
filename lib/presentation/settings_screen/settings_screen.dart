import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/app_export.dart';
import './widgets/settings_row_widget.dart';
import './widgets/settings_section_widget.dart';
import './widgets/settings_toggle_widget.dart';
import './widgets/webview_modal_widget.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // VPN Settings
  bool _killSwitchEnabled = true;
  bool _autoConnectEnabled = false;
  String _selectedProtocol = 'WireGuard';
  int _connectionTimeout = 30;

  // Browser Settings
  String _defaultSearchEngine = 'Google';
  bool _httpsEnforcementEnabled = true;
  bool _cookiesEnabled = true;

  // Privacy Settings
  bool _zeroLoggingEnabled = true;
  bool _darkThemeEnabled = true;

  // App Info
  String _appVersion = '';
  String _buildNumber = '';

  @override
  void initState() {
    super.initState();
    _loadSettings();
    _loadAppInfo();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _killSwitchEnabled = prefs.getBool('kill_switch') ?? true;
      _autoConnectEnabled = prefs.getBool('auto_connect') ?? false;
      _selectedProtocol = prefs.getString('protocol') ?? 'WireGuard';
      _connectionTimeout = prefs.getInt('connection_timeout') ?? 30;
      _defaultSearchEngine = prefs.getString('search_engine') ?? 'Google';
      _httpsEnforcementEnabled = prefs.getBool('https_enforcement') ?? true;
      _cookiesEnabled = prefs.getBool('cookies_enabled') ?? true;
      _zeroLoggingEnabled = prefs.getBool('zero_logging') ?? true;
      _darkThemeEnabled = prefs.getBool('dark_theme') ?? true;
    });
  }

  Future<void> _loadAppInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      _appVersion = packageInfo.version;
      _buildNumber = packageInfo.buildNumber;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('kill_switch', _killSwitchEnabled);
    await prefs.setBool('auto_connect', _autoConnectEnabled);
    await prefs.setString('protocol', _selectedProtocol);
    await prefs.setInt('connection_timeout', _connectionTimeout);
    await prefs.setString('search_engine', _defaultSearchEngine);
    await prefs.setBool('https_enforcement', _httpsEnforcementEnabled);
    await prefs.setBool('cookies_enabled', _cookiesEnabled);
    await prefs.setBool('zero_logging', _zeroLoggingEnabled);
    await prefs.setBool('dark_theme', _darkThemeEnabled);
  }

  void _showProtocolSelection() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.secondaryBackgroundDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
              Text(
                'Select Protocol',
                style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.h),
              ListTile(
                title: Text(
                  'WireGuard',
                  style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
                subtitle: Text(
                  'Recommended - Fast and secure',
                  style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                    fontSize: 12.sp,
                  ),
                ),
                trailing:
                    _selectedProtocol == 'WireGuard'
                        ? CustomIconWidget(
                          iconName: 'check_circle',
                          color: AppTheme.accentPrimary,
                          size: 20,
                        )
                        : null,
                onTap: () {
                  setState(() {
                    _selectedProtocol = 'WireGuard';
                  });
                  _saveSettings();
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text(
                  'OpenVPN',
                  style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
                subtitle: Text(
                  'Traditional protocol',
                  style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                    fontSize: 12.sp,
                  ),
                ),
                trailing:
                    _selectedProtocol == 'OpenVPN'
                        ? CustomIconWidget(
                          iconName: 'check_circle',
                          color: AppTheme.accentPrimary,
                          size: 20,
                        )
                        : null,
                onTap: () {
                  setState(() {
                    _selectedProtocol = 'OpenVPN';
                  });
                  _saveSettings();
                  Navigator.pop(context);
                },
              ),
              SizedBox(height: 2.h),
            ],
          ),
        );
      },
    );
  }

  void _showSearchEngineSelection() {
    final searchEngines = ['Google', 'DuckDuckGo', 'Bing', 'Yahoo'];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.secondaryBackgroundDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
              Text(
                'Default Search Engine',
                style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.h),
              ...searchEngines.map(
                (engine) => ListTile(
                  title: Text(
                    engine,
                    style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                  trailing:
                      _defaultSearchEngine == engine
                          ? CustomIconWidget(
                            iconName: 'check_circle',
                            color: AppTheme.accentPrimary,
                            size: 20,
                          )
                          : null,
                  onTap: () {
                    setState(() {
                      _defaultSearchEngine = engine;
                    });
                    _saveSettings();
                    Navigator.pop(context);
                  },
                ),
              ),
              SizedBox(height: 2.h),
            ],
          ),
        );
      },
    );
  }

  void _clearCache() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: AppTheme.secondaryBackgroundDark,
            title: Text(
              'Clear Cache',
              style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.textPrimary,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            content: Text(
              'This will clear all cached data from the browser. Continue?',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontSize: 14.sp,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Cache cleared successfully',
                        style: TextStyle(color: AppTheme.textPrimary),
                      ),
                      backgroundColor: AppTheme.surfaceAccent,
                    ),
                  );
                },
                child: Text(
                  'Clear',
                  style: TextStyle(
                    color: AppTheme.accentPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
    );
  }

  void _openPrivacyPolicy() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => const WebViewModalWidget(
              title: 'Privacy Policy',
              url: 'https://example.com/privacy-policy',
            ),
      ),
    );
  }

  void _openTermsOfService() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => const WebViewModalWidget(
              title: 'Terms of Service',
              url: 'https://example.com/terms-of-service',
            ),
      ),
    );
  }

  Future<void> _contactSupport() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'support@genzvpn.com',
      query:
          'subject=GenZ VPN Support&body=App Version: $_appVersion ($_buildNumber)',
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Could not open email client',
              style: TextStyle(color: AppTheme.textPrimary),
            ),
            backgroundColor: AppTheme.errorState,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryBackgroundDark,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.textPrimary,
            size: 24,
          ),
        ),
        title: Text(
          'Settings',
          style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
            color: AppTheme.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 2.h),
          child: Column(
            children: [
              // VPN Settings Section
              SettingsSectionWidget(
                title: 'VPN SETTINGS',
                children: [
                  SettingsRowWidget(
                    title: 'Kill Switch',
                    subtitle: 'Block traffic if VPN disconnects',
                    iconName: 'security',
                    trailing: SettingsToggleWidget(
                      value: _killSwitchEnabled,
                      onChanged: (value) {
                        setState(() {
                          _killSwitchEnabled = value;
                        });
                        _saveSettings();
                      },
                    ),
                    isFirst: true,
                  ),
                  SettingsRowWidget(
                    title: 'Auto-Connect',
                    subtitle: 'Connect automatically on app start',
                    iconName: 'power_settings_new',
                    trailing: SettingsToggleWidget(
                      value: _autoConnectEnabled,
                      onChanged: (value) {
                        setState(() {
                          _autoConnectEnabled = value;
                        });
                        _saveSettings();
                      },
                    ),
                  ),
                  SettingsRowWidget(
                    title: 'Protocol',
                    subtitle: _selectedProtocol,
                    iconName: 'vpn_key',
                    onTap: _showProtocolSelection,
                  ),
                  SettingsRowWidget(
                    title: 'Connection Timeout',
                    subtitle: '$_connectionTimeout seconds',
                    iconName: 'timer',
                    isLast: true,
                  ),
                ],
              ),

              // Browser Settings Section
              SettingsSectionWidget(
                title: 'BROWSER SETTINGS',
                children: [
                  SettingsRowWidget(
                    title: 'Default Search Engine',
                    subtitle: _defaultSearchEngine,
                    iconName: 'search',
                    onTap: _showSearchEngineSelection,
                    isFirst: true,
                  ),
                  SettingsRowWidget(
                    title: 'Force HTTPS',
                    subtitle: 'Enforce secure connections',
                    iconName: 'https',
                    trailing: SettingsToggleWidget(
                      value: _httpsEnforcementEnabled,
                      onChanged: (value) {
                        setState(() {
                          _httpsEnforcementEnabled = value;
                        });
                        _saveSettings();
                      },
                    ),
                  ),
                  SettingsRowWidget(
                    title: 'Cookies',
                    subtitle: 'Allow website cookies',
                    iconName: 'cookie',
                    trailing: SettingsToggleWidget(
                      value: _cookiesEnabled,
                      onChanged: (value) {
                        setState(() {
                          _cookiesEnabled = value;
                        });
                        _saveSettings();
                      },
                    ),
                  ),
                  SettingsRowWidget(
                    title: 'Clear Cache',
                    subtitle: 'Remove stored website data',
                    iconName: 'clear_all',
                    onTap: _clearCache,
                    isLast: true,
                  ),
                ],
              ),

              // Privacy Section
              SettingsSectionWidget(
                title: 'PRIVACY',
                children: [
                  SettingsRowWidget(
                    title: 'Zero Logging',
                    subtitle: 'No activity logs stored',
                    iconName: 'visibility_off',
                    trailing: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 2.w,
                        vertical: 0.5.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.successState,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'ENABLED',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    isFirst: true,
                  ),
                  SettingsRowWidget(
                    title: 'Privacy Policy',
                    subtitle: 'View our privacy policy',
                    iconName: 'privacy_tip',
                    onTap: _openPrivacyPolicy,
                  ),
                  SettingsRowWidget(
                    title: 'Dark Theme',
                    subtitle: 'Use dark appearance',
                    iconName: 'dark_mode',
                    trailing: SettingsToggleWidget(
                      value: _darkThemeEnabled,
                      onChanged: (value) {
                        setState(() {
                          _darkThemeEnabled = value;
                        });
                        _saveSettings();
                      },
                    ),
                    isLast: true,
                  ),
                ],
              ),

              // About Section
              SettingsSectionWidget(
                title: 'ABOUT',
                children: [
                  SettingsRowWidget(
                    title: 'App Version',
                    subtitle: '$_appVersion ($_buildNumber)',
                    iconName: 'info',
                    isFirst: true,
                  ),
                  SettingsRowWidget(
                    title: 'Terms of Service',
                    subtitle: 'View terms and conditions',
                    iconName: 'description',
                    onTap: _openTermsOfService,
                  ),
                  SettingsRowWidget(
                    title: 'Contact Support',
                    subtitle: 'Get help and support',
                    iconName: 'support_agent',
                    onTap: _contactSupport,
                    isLast: true,
                  ),
                ],
              ),

              SizedBox(height: 4.h),

              // Footer
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Column(
                  children: [
                    Text(
                      'GenZ VPN',
                      style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.accentPrimary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      'Secure browsing for the next generation',
                      style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                        fontSize: 12.sp,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      '© 2025 GenZ VPN. All rights reserved.',
                      style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                        fontSize: 10.sp,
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
