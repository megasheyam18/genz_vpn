# WARP.md

This file provides guidance to WARP (warp.dev) when working with code in this repository.

## Project Overview

GenZ VPN is a modern Flutter-based mobile VPN application featuring a contemporary dark theme with gold accents. The app provides VPN connectivity with an integrated secure browser, server selection, and comprehensive settings management.

**Key Features:**
- VPN connection management with server selection
- Integrated secure browser (accessible only when VPN is connected)
- Onboarding flow for new users
- Settings with kill switch and other VPN configurations
- Bookmark/saved pages management
- Contemporary dark minimalism UI with gold accents

## Development Commands

### Core Flutter Commands
```bash
# Install dependencies
flutter pub get

# Run the application (development)
flutter run

# Build for production
flutter build apk --release        # Android APK
flutter build appbundle --release  # Android App Bundle
flutter build ios --release        # iOS

# Run tests
flutter test                       # Unit and widget tests
flutter test test/widget_test.dart # Specific test file

# Code analysis and linting
flutter analyze                    # Static analysis
dart format .                      # Format all Dart files
dart format --set-exit-if-changed . # Format with exit code for CI

# Clean and rebuild
flutter clean && flutter pub get
```

### Platform-Specific Commands
```bash
# Android-specific
flutter run -d android
flutter build apk --split-per-abi  # Multiple APKs for different architectures

# iOS-specific (macOS only)
flutter run -d ios
flutter build ipa

# Desktop development
flutter run -d windows
flutter run -d macos
flutter run -d linux
```

## Architecture Overview

### Project Structure
The app follows a **feature-first architecture** with clear separation of concerns:

```
lib/
├── core/               # Core utilities and app exports
├── presentation/       # UI screens organized by feature
│   ├── splash_screen/     # App initialization
│   ├── onboarding_flow/   # User onboarding
│   ├── home_screen/       # Main VPN connection screen
│   ├── browser_screen/    # Integrated secure browser
│   ├── settings_screen/   # App configuration
│   └── saved_pages_screen/ # Bookmark management
├── routes/             # Navigation configuration
├── theme/              # Theming system (Contemporary Dark Minimalism)
└── widgets/            # Reusable UI components
```

### Key Architectural Patterns

**State Management:**
- Uses built-in Flutter StatefulWidget for local state
- No external state management libraries (Redux, BLoC, Riverpod) currently implemented
- Consider implementing provider pattern or BLoC for complex state scenarios

**Navigation:**
- Named route-based navigation using `AppRoutes` class
- Routes defined in `lib/routes/app_routes.dart`
- Bottom tab navigation with conditional browser access (VPN must be connected)

**Theme System:**
- Comprehensive dark-first theme in `lib/theme/app_theme.dart`
- Contemporary Dark Minimalism with Secure Midnight color palette
- Golden accent colors (#F5C842, #FFE066) throughout the UI
- Responsive design using the `sizer` package (percentage-based sizing)

**Widget Architecture:**
- Each screen has its own widget directory for component organization
- Reusable widgets in the root `widgets/` directory
- Custom icon and image widgets for consistent asset handling

## Critical Development Rules

### Asset Management
- **NEVER** add new asset directories (e.g., `assets/svg/`, `assets/icons/`)
- Only use existing directories: `assets/` and `assets/images/`
- All icons are handled via `CustomIconWidget` which uses Material Icons

### Font Management
- **NEVER** add local font files or font sections to `pubspec.yaml`
- Project uses Google Fonts exclusively via the `google_fonts` package
- Primary font: Inter for all UI text
- Monospace font: JetBrains Mono for technical data (IP addresses, connection times)

### Critical Dependencies
These dependencies are marked as CRITICAL and should NEVER be removed:
- `flutter` and `flutter/sdk` - Core Flutter framework
- `sizer` - Responsive design system (DO NOT REPLACE with other solutions)
- `flutter_svg` - SVG icon support
- `google_fonts` - Typography system
- `shared_preferences` - Local data storage
- `flutter_lints` - Code quality enforcement

### Device Orientation
- App is **locked to portrait mode** in `main.dart`
- This is critical for the VPN UI design - do not remove orientation lock

### Error Handling
- Custom error widget system in place (`CustomErrorWidget`)
- Error handling configuration is critical - do not modify

## Screen-Specific Guidance

### Home Screen (`/home-screen`)
- Main VPN connection interface with central connection button
- Server selection modal with country flags and latency info
- Real-time connection status display with timer
- Bottom tab navigation (Home, Browser, Settings)

### Browser Screen (`/browser-screen`)
- Only accessible when VPN is connected (enforced in navigation logic)
- Full-featured WebView implementation
- Tab management and bookmarking system
- VPN status indicator persistent in browser interface

### Settings Screen (`/settings-screen`)
- VPN configuration options including kill switch
- Theme and app preferences
- Privacy and security settings
- Uses modal WebViews for legal pages

### Onboarding Flow (`/onboarding-flow`)
- Multi-page introduction for new users
- Page indicator and navigation controls
- Sets up initial app state and preferences

## Testing Guidelines

### Widget Testing
- Primary test file: `test/widget_test.dart`
- Test critical user flows: VPN connection, browser access, settings
- Mock network calls and VPN connection states

### Key Testing Scenarios
```dart
// Test VPN connection flow
testWidgets('VPN connection toggles correctly', (tester) async {
  // Implementation for connection state testing
});

// Test browser access restriction
testWidgets('Browser requires VPN connection', (tester) async {
  // Test navigation restriction logic
});

// Test server selection
testWidgets('Server selection updates connection info', (tester) async {
  // Test server switching functionality
});
```

## Environment Configuration

The app uses `env.json` for API keys and configuration:
- Supabase configuration for potential backend integration
- AI service API keys for future features
- **NEVER commit real API keys** - use placeholder values in version control

## VPN Implementation Notes

**Current Implementation:**
- Mock VPN functionality for UI development
- Server list with latency simulation
- Connection state management with timers
- No actual VPN protocol implementation

**For Production VPN Integration:**
- Consider OpenVPN or WireGuard protocol implementation
- Implement native platform channels for VPN API access
- Add proper server infrastructure integration
- Implement real latency testing and server selection algorithms

## Browser Integration

The integrated browser uses `webview_flutter` with the following features:
- Tab management system
- Bookmark/saved pages functionality
- VPN-gated access (only available when VPN connected)
- Custom toolbar with navigation controls

## UI/UX Design Principles

**Color Scheme (Secure Midnight Palette):**
- Primary Background: `#1A1A1A`
- Secondary Background: `#2D2D2D`
- Accent Primary: `#F5C842` (Golden)
- Accent Secondary: `#FFE066`
- Success State: `#4CAF50`
- Warning State: `#FF9800`
- Error State: `#F44336`

**Typography:**
- Headlines: Inter 600-700 weight
- Body text: Inter 400 weight
- Technical data: JetBrains Mono
- Consistent letter spacing and line heights

**Responsive Design:**
- Uses `sizer` package for percentage-based layouts
- All sizes relative to screen dimensions (e.g., `50.w`, `20.h`)
- Consistent padding and margins using percentage values
