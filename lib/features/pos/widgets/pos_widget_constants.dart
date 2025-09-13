import 'package:flutter/material.dart';

/// Shared layout and sizing constants for POS widgets.
class PosWidgetConstants {
  // Card dimensions
  static const double categoryCardWidthDesktop = 152.0;
  static const double categoryCardWidthMobile = 132.0;
  static const double categoryCardHeightDesktop = 62.0;
  static const double categoryCardHeightMobile = 48.0;

  static const double itemCardWidthDesktop = 132.0;
  static const double itemCardWidthMobile = 159.0;
  static const double itemCardHeight = 186.0;

  // Spacing & Padding
  static const double spacingDesktop = 16.0;
  static const double spacingMobile = 12.0;
  static const double paddingDesktop = 24.0;
  static const double paddingMobile = 16.0;
  static const double cardInternalPadding = 6.0;
  static const double horizontalCardContentPadding = 8.0;

  // Border radius & sizes
  static const double cardBorderRadius = 8.0;
  static const double innerImageRadius = 6.0;
  static const double categoryIconSize = 18.0;
  static const double actionIconSize = 18.0;

  // Typography
  static const double categoryTitleFontDesktop = 14.0;
  static const double categoryTitleFontMobile = 12.0;
  static const double categorySubtitleFontDesktop = 12.0;
  static const double categorySubtitleFontMobile = 10.0;
  static const double itemTitleFont = 12.0;
  static const double itemPriceFont = 14.0;

  // Layout thresholds
  static const double desktopBreakpointWidth = 768.0;

  // Misc
  static const double smallGap = 4.0;
  static const double mediumGap = 6.0;
}

extension PosLayoutX on BuildContext {
  bool get isDesktopWidth => MediaQuery.of(this).size.width >= PosWidgetConstants.desktopBreakpointWidth;
}
