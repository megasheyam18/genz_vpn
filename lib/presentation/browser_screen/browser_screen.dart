import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../core/app_export.dart';
import './widgets/browser_bottom_bar_widget.dart';
import './widgets/browser_menu_widget.dart';
import './widgets/browser_toolbar_widget.dart';
import './widgets/tab_switcher_widget.dart';
import './widgets/vpn_status_indicator_widget.dart';

class BrowserScreen extends StatefulWidget {
  const BrowserScreen({super.key});

  @override
  State<BrowserScreen> createState() => _BrowserScreenState();
}

class _BrowserScreenState extends State<BrowserScreen>
    with TickerProviderStateMixin {
  late WebViewController _webViewController;
  bool _isLoading = false;
  bool _canGoBack = false;
  bool _canGoForward = false;
  bool _isIncognito = false;
  bool _showTabSwitcher = false;
  bool _showMenu = false;
  String _currentUrl = 'https://www.google.com';
  int _currentTabIndex = 0;

  // Mock VPN status
  bool _isVpnConnected = true;
  String _serverLocation = 'Singapore';
  String _ipAddress = '103.28.248.15';

  // Tab management
  List<Map<String, dynamic>> _tabs = [
    {
      'id': 1,
      'title': 'Google',
      'url': 'https://www.google.com',
      'isIncognito': false,
    },
  ];

  // Mock saved pages data
  final List<Map<String, dynamic>> _savedPages = [
    {
      'id': 1,
      'title': 'GitHub - The world\'s leading software development platform',
      'url': 'https://github.com',
      'favicon': 'https://github.githubassets.com/favicons/favicon.svg',
      'savedAt': DateTime.now().subtract(const Duration(hours: 2)),
    },
    {
      'id': 2,
      'title':
          'Stack Overflow - Where Developers Learn, Share, & Build Careers',
      'url': 'https://stackoverflow.com',
      'favicon': 'https://cdn.sstatic.net/Sites/stackoverflow/Img/favicon.ico',
      'savedAt': DateTime.now().subtract(const Duration(days: 1)),
    },
    {
      'id': 3,
      'title': 'Flutter - Build apps for any screen',
      'url': 'https://flutter.dev',
      'favicon':
          'https://flutter.dev/assets/images/shared/brand/flutter/logo/flutter-lockup.png',
      'savedAt': DateTime.now().subtract(const Duration(days: 3)),
    },
    {
      'id': 4,
      'title': 'Medium - Where good ideas find you',
      'url': 'https://medium.com',
      'favicon':
          'https://miro.medium.com/v2/resize:fill:152:152/1*sHhtYhaCe2Uc3IU0IgKwIQ.png',
      'savedAt': DateTime.now().subtract(const Duration(days: 5)),
    },
  ];

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  void _initializeWebView() {
    _webViewController =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setBackgroundColor(AppTheme.darkTheme.colorScheme.surface)
          ..setNavigationDelegate(
            NavigationDelegate(
              onProgress: (int progress) {
                setState(() {
                  _isLoading = progress < 100;
                });
              },
              onPageStarted: (String url) {
                setState(() {
                  _isLoading = true;
                  _currentUrl = url;
                });
                _updateCurrentTab(url: url);
              },
              onPageFinished: (String url) async {
                setState(() {
                  _isLoading = false;
                });
                _updateNavigationState();

                // Get page title
                final title = await _webViewController.getTitle();
                _updateCurrentTab(url: url, title: title);
              },
              onWebResourceError: (WebResourceError error) {
                debugPrint('WebView error: ${error.description}');
              },
            ),
          )
          ..loadRequest(Uri.parse(_currentUrl));
  }

  void _updateNavigationState() async {
    final canGoBack = await _webViewController.canGoBack();
    final canGoForward = await _webViewController.canGoForward();

    setState(() {
      _canGoBack = canGoBack;
      _canGoForward = canGoForward;
    });
  }

  void _updateCurrentTab({String? url, String? title}) {
    if (_currentTabIndex < _tabs.length) {
      setState(() {
        if (url != null) _tabs[_currentTabIndex]['url'] = url;
        if (title != null) _tabs[_currentTabIndex]['title'] = title;
      });
    }
  }

  void _onUrlSubmitted(String url) {
    String formattedUrl = url;

    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      if (url.contains('.') && !url.contains(' ')) {
        formattedUrl = 'https://$url';
      } else {
        formattedUrl =
            'https://www.google.com/search?q=${Uri.encodeComponent(url)}';
      }
    }

    _webViewController.loadRequest(Uri.parse(formattedUrl));
  }

  void _createNewTab({bool isIncognito = false}) {
    final newTab = {
      'id': DateTime.now().millisecondsSinceEpoch,
      'title': 'New Tab',
      'url': 'https://www.google.com',
      'isIncognito': isIncognito,
    };

    setState(() {
      _tabs.add(newTab);
      _currentTabIndex = _tabs.length - 1;
      _isIncognito = isIncognito;
      _showTabSwitcher = false;
    });

    _webViewController.loadRequest(Uri.parse('https://www.google.com'));
  }

  void _switchToTab(int index) {
    if (index < _tabs.length) {
      final tab = _tabs[index];
      setState(() {
        _currentTabIndex = index;
        _isIncognito = tab['isIncognito'] as bool;
        _showTabSwitcher = false;
      });

      _webViewController.loadRequest(Uri.parse(tab['url'] as String));
    }
  }

  void _closeTab(int index) {
    if (_tabs.length > 1 && index < _tabs.length) {
      setState(() {
        _tabs.removeAt(index);
        if (_currentTabIndex >= _tabs.length) {
          _currentTabIndex = _tabs.length - 1;
        }
      });

      if (_currentTabIndex >= 0) {
        final currentTab = _tabs[_currentTabIndex];
        _webViewController.loadRequest(Uri.parse(currentTab['url'] as String));
      }
    }
  }

  void _showContextMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder:
          (context) => BrowserMenuWidget(
            isIncognito: _isIncognito,
            onNewTab: () {
              Navigator.pop(context);
              _createNewTab();
            },
            onNewIncognitoTab: () {
              Navigator.pop(context);
              if (_isIncognito) {
                setState(() => _isIncognito = false);
              } else {
                _createNewTab(isIncognito: true);
              }
            },
            onBookmarks: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/saved-pages-screen');
            },
            onHistory: () {
              Navigator.pop(context);
              // History functionality would be implemented here
            },
            onDownloads: () {
              Navigator.pop(context);
              // Downloads functionality would be implemented here
            },
            onSettings: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/settings-screen');
            },
            onClose: () => Navigator.pop(context),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkTheme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Main browser content
          Column(
            children: [
              // VPN status indicator
              if (!_showTabSwitcher)
                VpnStatusIndicatorWidget(
                  isVpnConnected: _isVpnConnected,
                  serverLocation: _serverLocation,
                  ipAddress: _ipAddress,
                ),

              // Browser toolbar
              if (!_showTabSwitcher)
                BrowserToolbarWidget(
                  currentUrl: _currentUrl,
                  isLoading: _isLoading,
                  canGoBack: _canGoBack,
                  canGoForward: _canGoForward,
                  tabCount: _tabs.length,
                  onBack: () => _webViewController.goBack(),
                  onForward: () => _webViewController.goForward(),
                  onRefresh: () => _webViewController.reload(),
                  onTabSwitcher: () => setState(() => _showTabSwitcher = true),
                  onUrlSubmitted: _onUrlSubmitted,
                ),

              // WebView content
              if (!_showTabSwitcher)
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color:
                          _isIncognito
                              ? AppTheme.darkTheme.colorScheme.surface
                                  .withValues(alpha: 0.9)
                              : AppTheme.darkTheme.colorScheme.surface,
                    ),
                    child:
                        _isVpnConnected
                            ? WebViewWidget(controller: _webViewController)
                            : _buildVpnRequiredMessage(),
                  ),
                ),

              // Bottom toolbar
              if (!_showTabSwitcher)
                BrowserBottomBarWidget(
                  isIncognito: _isIncognito,
                  onHome:
                      () => _webViewController.loadRequest(
                        Uri.parse('https://www.google.com'),
                      ),
                  onBookmarks:
                      () => Navigator.pushNamed(context, '/saved-pages-screen'),
                  onShare: () {
                    // Share functionality would be implemented here
                  },
                  onMenu: () => _showContextMenu(context),
                  onIncognitoToggle: () {
                    if (_isIncognito) {
                      setState(() => _isIncognito = false);
                    } else {
                      _createNewTab(isIncognito: true);
                    }
                  },
                ),
            ],
          ),

          // Tab switcher overlay
          if (_showTabSwitcher)
            TabSwitcherWidget(
              tabs: _tabs,
              currentTabIndex: _currentTabIndex,
              onTabSelected: _switchToTab,
              onTabClosed: _closeTab,
              onNewTab: () => _createNewTab(),
              onClose: () => setState(() => _showTabSwitcher = false),
            ),

          // Incognito mode indicator
          if (_isIncognito && !_showTabSwitcher)
            Positioned(
              top: MediaQuery.of(context).padding.top + 1.h,
              right: 4.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: AppTheme.darkTheme.colorScheme.surface.withValues(
                    alpha: 0.9,
                  ),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppTheme.darkTheme.colorScheme.outline,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomIconWidget(
                      iconName: 'security',
                      color: AppTheme.darkTheme.colorScheme.primary,
                      size: 4.w,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      'Incognito',
                      style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                        color: AppTheme.darkTheme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildVpnRequiredMessage() {
    return Center(
      child: Container(
        margin: EdgeInsets.all(6.w),
        padding: EdgeInsets.all(6.w),
        decoration: BoxDecoration(
          color: AppTheme.darkTheme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppTheme.darkTheme.colorScheme.shadow,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.darkTheme.colorScheme.error.withValues(
                  alpha: 0.2,
                ),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: 'shield_outlined',
                color: AppTheme.darkTheme.colorScheme.error,
                size: 12.w,
              ),
            ),

            SizedBox(height: 3.h),

            Text(
              'VPN Connection Required',
              style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                color: AppTheme.darkTheme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 2.h),

            Text(
              'Please connect to VPN first to browse securely. All browsing traffic will be routed through encrypted VPN tunnels for your privacy and security.',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.darkTheme.colorScheme.onSurface.withValues(
                  alpha: 0.7,
                ),
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 4.h),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/home-screen'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.darkTheme.colorScheme.primary,
                  foregroundColor: AppTheme.darkTheme.colorScheme.onPrimary,
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomIconWidget(
                      iconName: 'shield',
                      color: AppTheme.darkTheme.colorScheme.onPrimary,
                      size: 5.w,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Connect to VPN',
                      style: AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
