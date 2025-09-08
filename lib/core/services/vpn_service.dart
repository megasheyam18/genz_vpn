import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:openvpn_flutter/openvpn_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

/// VPN connection states
enum VpnStatus {
  disconnected,
  connecting,
  connected,
  disconnecting,
  error,
  reconnecting,
}

/// VPN server configuration
class VpnServer {
  final String name;
  final String country;
  final String countryCode;
  final String flagUrl;
  final String ovpnConfigUrl;
  final bool isPremium;

  const VpnServer({
    required this.name,
    required this.country,
    required this.countryCode,
    required this.flagUrl,
    required this.ovpnConfigUrl,
    this.isPremium = false,
  });
}

/// VPN connection information
class VpnConnectionInfo {
  final String? publicIp;
  final String? country;
  final String? countryCode;
  final String? city;
  final String? region;
  final Duration? connectionDuration;
  final VpnStatus status;

  const VpnConnectionInfo({
    this.publicIp,
    this.country,
    this.countryCode,
    this.city,
    this.region,
    this.connectionDuration,
    required this.status,
  });

  VpnConnectionInfo copyWith({
    String? publicIp,
    String? country,
    String? countryCode,
    String? city,
    String? region,
    Duration? connectionDuration,
    VpnStatus? status,
  }) {
    return VpnConnectionInfo(
      publicIp: publicIp ?? this.publicIp,
      country: country ?? this.country,
      countryCode: countryCode ?? this.countryCode,
      city: city ?? this.city,
      region: region ?? this.region,
      connectionDuration: connectionDuration ?? this.connectionDuration,
      status: status ?? this.status,
    );
  }
}

/// Main VPN service class
class VpnService extends ChangeNotifier {
  static final VpnService _instance = VpnService._internal();
  factory VpnService() => _instance;
  VpnService._internal();

  // OpenVPN instance
  late OpenVPN _openVpn;
  
  // Current connection state
  VpnConnectionInfo _connectionInfo = const VpnConnectionInfo(
    status: VpnStatus.disconnected,
  );
  
  VpnServer? _currentServer;
  DateTime? _connectionStartTime;
  Timer? _connectionTimer;
  Timer? _reconnectTimer;
  
  bool _killSwitchEnabled = false;
  bool _autoReconnectEnabled = true;
  int _reconnectAttempts = 0;
  static const int _maxReconnectAttempts = 3;

  // Available VPN servers
  static const List<VpnServer> availableServers = [
    VpnServer(
      name: 'United States - New York',
      country: 'United States',
      countryCode: 'US',
      flagUrl: 'https://flagcdn.com/w80/us.png',
      ovpnConfigUrl: 'https://myserver.com/vpn/us.ovpn',
    ),
    VpnServer(
      name: 'Japan - Tokyo',
      country: 'Japan',
      countryCode: 'JP',
      flagUrl: 'https://flagcdn.com/w80/jp.png',
      ovpnConfigUrl: 'https://myserver.com/vpn/japan.ovpn',
    ),
    VpnServer(
      name: 'United Kingdom - London',
      country: 'United Kingdom',
      countryCode: 'GB',
      flagUrl: 'https://flagcdn.com/w80/gb.png',
      ovpnConfigUrl: 'https://myserver.com/vpn/uk.ovpn',
    ),
  ];

  // Getters
  VpnConnectionInfo get connectionInfo => _connectionInfo;
  VpnServer? get currentServer => _currentServer;
  bool get isConnected => _connectionInfo.status == VpnStatus.connected;
  bool get isConnecting => _connectionInfo.status == VpnStatus.connecting;
  bool get killSwitchEnabled => _killSwitchEnabled;
  bool get autoReconnectEnabled => _autoReconnectEnabled;

  /// Initialize the VPN service
  Future<void> initialize() async {
    _openVpn = OpenVPN(
      onVpnStatusChanged: _onVpnStatusChanged,
      onVpnStageChanged: _onVpnStageChanged,
    );

    // Request necessary permissions
    await _requestPermissions();
    
    // Initialize with first server by default
    _currentServer = availableServers.first;
  }

  /// Request necessary permissions for VPN
  Future<void> _requestPermissions() async {
    // Request VPN permission (this will show system dialog)
    await Permission.systemAlertWindow.request();
    
    // For Android, we need to handle VPN permission through the OpenVPN plugin
    // The actual VPN permission will be requested when connecting
  }

  /// Handle VPN status changes
  void _onVpnStatusChanged(data) {
    debugPrint('VPN Status Changed: $data');
    
    if (data == null) return;
    
    final status = _parseVpnStatus(data);
    _updateConnectionInfo(status: status);

    // Handle reconnection logic
    if (status == VpnStatus.disconnected && 
        _autoReconnectEnabled && 
        _reconnectAttempts < _maxReconnectAttempts &&
        _currentServer != null) {
      _scheduleReconnect();
    } else if (status == VpnStatus.connected) {
      _reconnectAttempts = 0;
      _cancelReconnect();
      _startConnectionTimer();
      _fetchPublicIpInfo();
    } else if (status == VpnStatus.disconnected) {
      _stopConnectionTimer();
    }
  }

  /// Handle VPN stage changes
  void _onVpnStageChanged(data, raw) {
    debugPrint('VPN Stage Changed: $data, Raw: $raw');
    // Handle specific stage changes if needed
  }

  /// Parse VPN status from OpenVPN data
  VpnStatus _parseVpnStatus(dynamic data) {
    final String statusStr = data.toString().toLowerCase();
    
    if (statusStr.contains('connected')) {
      return VpnStatus.connected;
    } else if (statusStr.contains('connecting') || statusStr.contains('wait')) {
      return VpnStatus.connecting;
    } else if (statusStr.contains('disconnecting')) {
      return VpnStatus.disconnecting;
    } else if (statusStr.contains('reconnecting')) {
      return VpnStatus.reconnecting;
    } else if (statusStr.contains('error') || statusStr.contains('failed')) {
      return VpnStatus.error;
    }
    
    return VpnStatus.disconnected;
  }

  /// Connect to VPN with specified server
  Future<bool> connect({VpnServer? server}) async {
    try {
      server ??= _currentServer ?? availableServers.first;
      _currentServer = server;
      
      _updateConnectionInfo(status: VpnStatus.connecting);
      
      // Download and prepare config file
      final configContent = await _downloadConfig(server.ovpnConfigUrl);
      if (configContent == null) {
        _updateConnectionInfo(status: VpnStatus.error);
        return false;
      }

      // Save config file
      final configFile = await _saveConfigFile(configContent, server.countryCode);
      
      // Connect using OpenVPN
      _openVpn.connect(
        configFile,
        server.name,
        username: '', // Add if needed
        password: '', // Add if needed
        bypassPackages: _killSwitchEnabled ? [] : null,
      );

      _connectionStartTime = DateTime.now();
      return true;
      
    } catch (e) {
      debugPrint('VPN Connection Error: $e');
      _updateConnectionInfo(status: VpnStatus.error);
      return false;
    }
  }

  /// Disconnect from VPN
  Future<void> disconnect() async {
    try {
      _updateConnectionInfo(status: VpnStatus.disconnecting);
      _cancelReconnect();
      _stopConnectionTimer();
      
      _openVpn.disconnect();
      
      _connectionStartTime = null;
      _updateConnectionInfo(
        status: VpnStatus.disconnected,
        publicIp: null,
        country: null,
        countryCode: null,
        city: null,
        region: null,
        connectionDuration: null,
      );
      
    } catch (e) {
      debugPrint('VPN Disconnect Error: $e');
      _updateConnectionInfo(status: VpnStatus.error);
    }
  }

  /// Toggle VPN connection
  Future<bool> toggleConnection({VpnServer? server}) async {
    if (isConnected || isConnecting) {
      await disconnect();
      return false;
    } else {
      return await connect(server: server);
    }
  }

  /// Download OVPN config file from URL
  Future<String?> _downloadConfig(String url) async {
    try {
      final response = await http.get(Uri.parse(url)).timeout(
        const Duration(seconds: 30),
      );
      
      if (response.statusCode == 200) {
        return response.body;
      } else {
        debugPrint('Failed to download config: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      debugPrint('Config download error: $e');
      return null;
    }
  }

  /// Save config file to device storage
  Future<String> _saveConfigFile(String content, String countryCode) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/vpn_config_$countryCode.ovpn');
    await file.writeAsString(content);
    return file.path;
  }

  /// Fetch public IP information
  Future<void> _fetchPublicIpInfo() async {
    try {
      // Try ipinfo.io first
      var response = await http.get(
        Uri.parse('https://ipinfo.io/json'),
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = _parseIpInfoResponse(response.body);
        if (data != null) {
          _updateConnectionInfo(
            publicIp: data['ip'],
            country: data['country'],
            countryCode: data['countryCode'],
            city: data['city'],
            region: data['region'],
          );
          return;
        }
      }
      
      // Fallback to api.myip.com
      response = await http.get(
        Uri.parse('https://api.myip.com'),
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = _parseMyIpResponse(response.body);
        if (data != null) {
          _updateConnectionInfo(
            publicIp: data['ip'],
            country: data['country'],
            countryCode: data['countryCode'],
          );
        }
      }
      
    } catch (e) {
      debugPrint('Failed to fetch IP info: $e');
    }
  }

  /// Parse ipinfo.io response
  Map<String, String>? _parseIpInfoResponse(String responseBody) {
    try {
      // Basic JSON parsing without additional dependencies
      final jsonRegex = RegExp(r'"(\w+)"\s*:\s*"([^"]*)"');
      final matches = jsonRegex.allMatches(responseBody);
      
      final Map<String, String> data = {};
      for (final match in matches) {
        if (match.groupCount >= 2) {
          data[match.group(1)!] = match.group(2)!;
        }
      }
      
      return {
        'ip': data['ip'] ?? '',
        'country': _getFullCountryName(data['country'] ?? ''),
        'countryCode': data['country'] ?? '',
        'city': data['city'] ?? '',
        'region': data['region'] ?? '',
      };
    } catch (e) {
      debugPrint('Error parsing ipinfo response: $e');
      return null;
    }
  }

  /// Parse api.myip.com response
  Map<String, String>? _parseMyIpResponse(String responseBody) {
    try {
      final jsonRegex = RegExp(r'"(\w+)"\s*:\s*"([^"]*)"');
      final matches = jsonRegex.allMatches(responseBody);
      
      final Map<String, String> data = {};
      for (final match in matches) {
        if (match.groupCount >= 2) {
          data[match.group(1)!] = match.group(2)!;
        }
      }
      
      return {
        'ip': data['ip'] ?? '',
        'country': _getFullCountryName(data['cc'] ?? ''),
        'countryCode': data['cc'] ?? '',
      };
    } catch (e) {
      debugPrint('Error parsing myip response: $e');
      return null;
    }
  }

  /// Convert country code to full country name
  String _getFullCountryName(String countryCode) {
    const countryMap = {
      'US': 'United States',
      'JP': 'Japan',
      'GB': 'United Kingdom',
      'UK': 'United Kingdom',
      'CA': 'Canada',
      'DE': 'Germany',
      'FR': 'France',
      'AU': 'Australia',
      'IN': 'India',
      'SG': 'Singapore',
    };
    
    return countryMap[countryCode.toUpperCase()] ?? countryCode;
  }

  /// Start connection timer
  void _startConnectionTimer() {
    _connectionTimer?.cancel();
    _connectionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_connectionStartTime != null) {
        final duration = DateTime.now().difference(_connectionStartTime!);
        _updateConnectionInfo(connectionDuration: duration);
      }
    });
  }

  /// Stop connection timer
  void _stopConnectionTimer() {
    _connectionTimer?.cancel();
    _connectionTimer = null;
  }

  /// Schedule reconnection attempt
  void _scheduleReconnect() {
    if (_reconnectAttempts >= _maxReconnectAttempts) return;
    
    _reconnectAttempts++;
    _updateConnectionInfo(status: VpnStatus.reconnecting);
    
    _reconnectTimer = Timer(Duration(seconds: 5 * _reconnectAttempts), () {
      if (_currentServer != null) {
        connect(server: _currentServer);
      }
    });
  }

  /// Cancel reconnection attempts
  void _cancelReconnect() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _reconnectAttempts = 0;
  }

  /// Update connection info and notify listeners
  void _updateConnectionInfo({
    VpnStatus? status,
    String? publicIp,
    String? country,
    String? countryCode,
    String? city,
    String? region,
    Duration? connectionDuration,
  }) {
    _connectionInfo = _connectionInfo.copyWith(
      status: status,
      publicIp: publicIp,
      country: country,
      countryCode: countryCode,
      city: city,
      region: region,
      connectionDuration: connectionDuration,
    );
    
    notifyListeners();
  }

  /// Set kill switch state
  void setKillSwitch(bool enabled) {
    _killSwitchEnabled = enabled;
    notifyListeners();
  }

  /// Set auto-reconnect state
  void setAutoReconnect(bool enabled) {
    _autoReconnectEnabled = enabled;
    if (!enabled) {
      _cancelReconnect();
    }
    notifyListeners();
  }

  /// Get connection status text
  String getStatusText() {
    switch (_connectionInfo.status) {
      case VpnStatus.disconnected:
        return 'Disconnected';
      case VpnStatus.connecting:
        return 'Connecting...';
      case VpnStatus.connected:
        return 'Connected';
      case VpnStatus.disconnecting:
        return 'Disconnecting...';
      case VpnStatus.reconnecting:
        return 'Reconnecting...';
      case VpnStatus.error:
        return 'Connection Error';
    }
  }

  /// Format connection duration
  String getFormattedDuration() {
    final duration = _connectionInfo.connectionDuration;
    if (duration == null) return '00:00:00';
    
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    
    return '$hours:$minutes:$seconds';
  }

  @override
  void dispose() {
    _connectionTimer?.cancel();
    _reconnectTimer?.cancel();
    super.dispose();
  }
}
