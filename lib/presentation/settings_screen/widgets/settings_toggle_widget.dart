import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class SettingsToggleWidget extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const SettingsToggleWidget({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      onChanged: onChanged,
      activeColor: AppTheme.accentPrimary,
      activeTrackColor: AppTheme.accentPrimary.withValues(alpha: 0.3),
      inactiveThumbColor: AppTheme.textSecondary,
      inactiveTrackColor: AppTheme.surfaceAccent,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
