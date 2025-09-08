<<<<<<< HEAD
# Flutter

A modern Flutter-based mobile application utilizing the latest mobile development technologies and tools for building responsive cross-platform applications.

## 📋 Prerequisites

- Flutter SDK (^3.29.2)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android SDK / Xcode (for iOS development)

## 🛠️ Installation

1. Install dependencies:
```bash
flutter pub get
```

2. Run the application:
```bash
flutter run
```

## 📁 Project Structure

```
flutter_app/
├── android/            # Android-specific configuration
├── ios/                # iOS-specific configuration
├── lib/
│   ├── core/           # Core utilities and services
│   │   └── utils/      # Utility classes
│   ├── presentation/   # UI screens and widgets
│   │   └── splash_screen/ # Splash screen implementation
│   ├── routes/         # Application routing
│   ├── theme/          # Theme configuration
│   ├── widgets/        # Reusable UI components
│   └── main.dart       # Application entry point
├── assets/             # Static assets (images, fonts, etc.)
├── pubspec.yaml        # Project dependencies and configuration
└── README.md           # Project documentation
```

## 🧩 Adding Routes

To add new routes to the application, update the `lib/routes/app_routes.dart` file:

```dart
import 'package:flutter/material.dart';
import 'package:package_name/presentation/home_screen/home_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String home = '/home';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    home: (context) => const HomeScreen(),
    // Add more routes as needed
  }
}
```

## 🎨 Theming

This project includes a comprehensive theming system with both light and dark themes:

```dart
// Access the current theme
ThemeData theme = Theme.of(context);

// Use theme colors
Color primaryColor = theme.colorScheme.primary;
```

The theme configuration includes:
- Color schemes for light and dark modes
- Typography styles
- Button themes
- Input decoration themes
- Card and dialog themes

## 📱 Responsive Design

The app is built with responsive design using the Sizer package:

```dart
// Example of responsive sizing
Container(
  width: 50.w, // 50% of screen width
  height: 20.h, // 20% of screen height
  child: Text('Responsive Container'),
)
```
## 📦 Deployment

Build the application for production:

```bash
# For Android
flutter build apk --release

# For iOS
flutter build ios --release
```

## 🙏 Acknowledgments
- Built with [Rocket.new](https://rocket.new)
- Powered by [Flutter](https://flutter.dev) & [Dart](https://dart.dev)
- Styled with Material Design

Built with ❤️ on Rocket.new
=======
# GenZ VPN - Flutter OpenVPN Application

A modern Flutter VPN application with OpenVPN integration featuring contemporary dark UI design.

## 🔥 Key Features

### VPN Functionality
- **Real OpenVPN Integration** using `openvpn_flutter` plugin
- **Multi-Server Support** with United States, Japan, and United Kingdom servers
- **Automatic IP Verification** using ipinfo.io and api.myip.com APIs
- **Auto-Reconnect** functionality with intelligent retry logic
- **Kill Switch** support for enhanced security
- **Real-time Connection Status** with duration tracking

### UI Features
- **Modern Dark Theme** with golden accent colors (#F5C842)
- **Country Selection Dropdown** with flag icons
- **Large Connect/Disconnect Button** with animated states
- **Connection Info Display** showing IP, location, and duration
- **Responsive Design** using Sizer package
- **Browser Integration** (VPN-gated access)

## 🚀 VPN Configuration

### Server Configuration
The app supports multiple VPN servers through .ovpn config files:

```dart
static const List<VpnServer> availableServers = [
  VpnServer(
    name: 'United States - New York',
    country: 'United States',
    countryCode: 'US',
    ovpnConfigUrl: 'https://myserver.com/vpn/us.ovpn',
  ),
  // Add more servers...
];
```

### OpenVPN Integration
- Downloads .ovpn configuration files from URLs
- Manages VPN connection lifecycle
- Handles connection state changes
- Implements automatic reconnection
- Provides real-time status updates

### IP Verification
After connecting, the app verifies the VPN connection by:
1. Fetching public IP information from ipinfo.io
2. Fallback to api.myip.com if primary fails
3. Displaying current IP, country, and location
4. Real-time connection duration tracking

## 📱 Development

### Prerequisites
- Flutter SDK (^3.6.0)
- Android SDK with VPN permissions support
- Valid .ovpn configuration files hosted on accessible URLs

### Setup
1. Clone the repository
2. Run `flutter pub get`
3. Update server URLs in `lib/core/services/vpn_service.dart`
4. Build and run: `flutter run`

### VPN Server Setup
To use real VPN functionality, you need:
1. OpenVPN server with valid certificates
2. Generated .ovpn configuration files
3. Accessible URLs hosting the config files
4. Update the server list in VpnService

### Android Permissions
The app requires these permissions (automatically handled):
- `BIND_VPN_SERVICE` - Core VPN functionality
- `SYSTEM_ALERT_WINDOW` - VPN system integration
- `ACCESS_NETWORK_STATE` - Network monitoring
- `INTERNET` - Network access

## 🔐 Security Features

- **Kill Switch**: Blocks traffic when VPN disconnects
- **Auto-Reconnect**: Automatically reconnects on connection drops
- **Real-time Monitoring**: Continuous connection status verification
- **Secure Configuration**: Encrypted .ovpn file handling

## 🎨 UI Design

- **Contemporary Dark Minimalism** theme
- **Golden Accent Colors** throughout the interface  
- **Responsive Design** with percentage-based layouts
- **Animated Connection States** with visual feedback
- **Material Design 3** components and interactions

>>>>>>> c556f05640cd865c83f8301a1b51f18157aa30b0
