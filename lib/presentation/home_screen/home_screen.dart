import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/connection_button_widget.dart';
import './widgets/connection_status_widget.dart';
import './widgets/server_list_modal.dart';
import './widgets/server_selection_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  bool _isConnected = false;
  bool _killSwitchEnabled = false;
  bool _isConnecting = false;
  DateTime? _connectionStartTime;

  // Mock server data
  final List<Map<String, dynamic>> _servers = [
    {
      "id": 1,
      "name": "India - Mumbai",
      "country": "India",
      "flag": "https://flagcdn.com/w80/in.png",
      "latency": 45,
      "strength": 4,
      "isPremium": false,
    },
    {
      "id": 2,
      "name": "Singapore - Central",
      "country": "Singapore",
      "flag": "https://flagcdn.com/w80/sg.png",
      "latency": 28,
      "strength": 4,
      "isPremium": true,
    },
    {
      "id": 3,
      "name": "USA - New York",
      "country": "United States",
      "flag": "https://flagcdn.com/w80/us.png",
      "latency": 156,
      "strength": 3,
      "isPremium": true,
    },
    {
      "id": 4,
      "name": "USA - Los Angeles",
      "country": "United States",
      "flag": "https://flagcdn.com/w80/us.png",
      "latency": 178,
      "strength": 3,
      "isPremium": false,
    },
    {
      "id": 5,
      "name": "India - Delhi",
      "country": "India",
      "flag": "https://flagcdn.com/w80/in.png",
      "latency": 52,
      "strength": 3,
      "isPremium": false,
    },
  ];

  late Map<String, dynamic> _selectedServer;
  late Map<String, dynamic> _connectionInfo;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _selectedServer = _servers[0];
    _connectionInfo = {
      "ipAddress": "192.168.1.1",
      "serverLocation": "Disconnected",
      "latency": 0,
      "connectionTime": "00:00:00",
    };
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleConnection() async {
    if (_isConnecting) return;

    setState(() => _isConnecting = true);
    HapticFeedback.heavyImpact();

    // Simulate connection process
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isConnected = !_isConnected;
      _isConnecting = false;

      if (_isConnected) {
        _connectionStartTime = DateTime.now();
        _connectionInfo = {
          "ipAddress": "203.0.113.${DateTime.now().millisecond}",
          "serverLocation": _selectedServer["name"],
          "latency": _selectedServer["latency"],
          "connectionTime": "00:00:00",
        };
        _startConnectionTimer();
      } else {
        _connectionStartTime = null;
        _connectionInfo = {
          "ipAddress": "192.168.1.1",
          "serverLocation": "Disconnected",
          "latency": 0,
          "connectionTime": "00:00:00",
        };
      }
    });

    HapticFeedback.lightImpact();
  }

  void _startConnectionTimer() {
    if (_connectionStartTime != null) {
      Future.delayed(const Duration(seconds: 1), () {
        if (_isConnected && _connectionStartTime != null && mounted) {
          final duration = DateTime.now().difference(_connectionStartTime!);
          final hours = duration.inHours.toString().padLeft(2, '0');
          final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
          final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');

          setState(() {
            _connectionInfo["connectionTime"] = "$hours:$minutes:$seconds";
          });

          _startConnectionTimer();
        }
      });
    }
  }

  void _showServerSelection() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => ServerListModal(
            servers: _servers,
            selectedServer: _selectedServer,
            onServerSelected: (server) {
              setState(() {
                _selectedServer = server;
                if (_isConnected) {
                  _connectionInfo["serverLocation"] = server["name"];
                  _connectionInfo["latency"] = server["latency"];
                }
              });
            },
          ),
    );
  }

  void _navigateToTab(int index) {
    switch (index) {
      case 0:
        // Already on Home
        break;
      case 1:
        if (_isConnected) {
          Navigator.pushNamed(context, '/browser-screen');
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Connect to VPN first to access secure browser',
                style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textPrimary,
                ),
              ),
              backgroundColor: AppTheme.warningState,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        }
        break;
      case 2:
        Navigator.pushNamed(context, '/settings-screen');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: AppTheme.accentPrimary.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: CustomIconWidget(
                      iconName: 'shield',
                      color: AppTheme.accentPrimary,
                      size: 24,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    'GenZ VPN',
                    style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 3.w,
                      vertical: 1.h,
                    ),
                    decoration: BoxDecoration(
                      color:
                          _isConnected
                              ? AppTheme.successState.withValues(alpha: 0.2)
                              : AppTheme.textSecondary.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 2.w,
                          height: 2.w,
                          decoration: BoxDecoration(
                            color:
                                _isConnected
                                    ? AppTheme.successState
                                    : AppTheme.textSecondary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          _isConnected ? 'SECURE' : 'UNSECURE',
                          style: AppTheme.darkTheme.textTheme.labelSmall
                              ?.copyWith(
                                color:
                                    _isConnected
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
            ),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    SizedBox(height: 2.h),

                    // Server Selection
                    ServerSelectionWidget(
                      selectedServer: _selectedServer,
                      onTap: _showServerSelection,
                    ),

                    SizedBox(height: 4.h),

                    // Connection Button
                    ConnectionButtonWidget(
                      isConnected: _isConnected,
                      onTap: _toggleConnection,
                    ),

                    SizedBox(height: 4.h),

                    // Connection Status
                    ConnectionStatusWidget(
                      isConnected: _isConnected,
                      connectionInfo: _connectionInfo,
                      killSwitchEnabled: _killSwitchEnabled,
                      onKillSwitchToggle: (value) {
                        setState(() => _killSwitchEnabled = value);
                        HapticFeedback.selectionClick();
                      },
                    ),

                    SizedBox(height: 2.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.secondaryBackgroundDark,
          boxShadow: [
            BoxShadow(
              color: AppTheme.shadowDark,
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: TabBar(
            controller: _tabController,
            onTap: _navigateToTab,
            tabs: [
              Tab(
                icon: CustomIconWidget(
                  iconName: 'home',
                  color: AppTheme.accentPrimary,
                  size: 24,
                ),
                text: 'Home',
              ),
              Tab(
                icon: CustomIconWidget(
                  iconName: 'language',
                  color:
                      _isConnected
                          ? AppTheme.textSecondary
                          : AppTheme.textSecondary.withValues(alpha: 0.5),
                  size: 24,
                ),
                text: 'Browser',
              ),
              Tab(
                icon: CustomIconWidget(
                  iconName: 'settings',
                  color: AppTheme.textSecondary,
                  size: 24,
                ),
                text: 'Settings',
              ),
            ],
            labelColor: AppTheme.accentPrimary,
            unselectedLabelColor: AppTheme.textSecondary,
            indicatorColor: AppTheme.accentPrimary,
            indicatorWeight: 3,
            labelStyle: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: AppTheme.darkTheme.textTheme.labelSmall
                ?.copyWith(fontWeight: FontWeight.w400),
          ),
        ),
      ),
    );
  }
}
