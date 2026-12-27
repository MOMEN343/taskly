import 'package:flutter/material.dart';

/// Shared spacing, sizing, border radius, and elevation constants.
abstract final class AppDimensions {
  // Spacing & gaps
  static const double space2 = 2;
  static const double space3 = 3;
  static const double space4 = 4;
  static const double space5 = 5;
  static const double space6 = 6;
  static const double space7 = 7;
  static const double space8 = 8;
  static const double space9 = 9;
  static const double space10 = 10;
  static const double space12 = 12;
  static const double space14 = 14;
  static const double space16 = 16;
  static const double space18 = 18;
  static const double space20 = 20;
  static const double space22 = 22;
  static const double space24 = 24;
  static const double space28 = 28;
  static const double space30 = 30;
  static const double space32 = 32;
  static const double space36 = 36;
  static const double space40 = 40;

  // Border radii
  static const double radius2 = 2;
  static const double radius6 = 6;
  static const double radius8 = 8;
  static const double radius10 = 10;
  static const double radius12 = 12;
  static const double radius14 = 14;
  static const double radius16 = 16;
  static const double radius18 = 18;
  static const double radius20 = 20;
  static const double radius22 = 22;
  static const double radius24 = 24;

  // Sizes & widths
  static const double buttonHeight = 56;
  static const double submitButtonHeight = 52;
  static const double loaderSize = 24;
  static const double loaderSizeMedium = 22;
  static const double loaderSizeSmall = 18;
  static const double strokeWidthThin = 2;
  static const double strokeWidthMedium = 2.5;
  static const double strokeWidthProgress = 7;

  static const double iconSizeSmall = 13;
  static const double iconSize14 = 14;
  static const double iconSize16 = 16;
  static const double iconSize18 = 18;
  static const double iconSize20 = 20;
  static const double iconSize21 = 21;
  static const double iconSize28 = 28;
  static const double iconSize42 = 42;
  static const double iconSize52 = 52;

  static const double dotSizeSmall = 5;
  static const double dotSize6 = 6;
  static const double dotSize8 = 8;
  static const double checkboxSize = 26;
  static const double dragHandleWidth = 40;
  static const double dragHandleHeight = 4;
  static const double iconBoxSize = 40;
  static const double infoIconBoxSize = 42;
  static const double logoContainerSize = 76;
  static const double avatarRadius = 23;
  static const double profileAvatarRadius = 48;
  static const double progressRingSize = 72;
  static const double dateItemWidth = 58;
  static const double formMaxWidth = 420;
  static const double dividerHeight = 1;
  static const double borderWidthDefault = 1;
  static const double borderWidthFocused = 1.5;
  static const double borderWidthThick = 2;

  // Elevations & shadows
  static const double elevationNone = 0;
  static const double elevationFab = 4;
  static const double shadowBlurSmall = 6;
  static const double shadowBlurMedium = 8;
  static const double shadowBlurLarge = 10;
  static const double shadowBlurXLarge = 14;
  static const Offset shadowOffsetSmall = Offset(0, 2);
  static const Offset shadowOffsetMedium = Offset(0, 3);
  static const Offset shadowOffsetLarge = Offset(0, 4);
  static const Offset shadowOffsetXLarge = Offset(0, 6);

  // Common paddings
  static const EdgeInsets zeroPadding = EdgeInsets.zero;
  static const EdgeInsets pagePadding = EdgeInsets.all(space24);
  static const EdgeInsets homePadding = EdgeInsets.symmetric(
    horizontal: space20,
    vertical: space16,
  );
  static const EdgeInsets registerPadding = EdgeInsets.symmetric(
    horizontal: space24,
    vertical: space32,
  );
  static const EdgeInsets profilePadding = EdgeInsets.fromLTRB(
    space20,
    space12,
    space20,
    space24,
  );
  static const EdgeInsets inputContentPadding = EdgeInsets.symmetric(
    horizontal: space18,
    vertical: space18,
  );
  static const EdgeInsets cardPadding = EdgeInsets.all(space16);
  static const EdgeInsets cardPaddingLarge = EdgeInsets.all(space20);
  static const EdgeInsets infoCardPadding = EdgeInsets.all(space18);
  static const EdgeInsets profileHeaderPadding = EdgeInsets.symmetric(
    vertical: space32,
    horizontal: space20,
  );
  static const EdgeInsets badgePadding = EdgeInsets.symmetric(
    horizontal: space14,
    vertical: space7,
  );
  static const EdgeInsets chipPadding = EdgeInsets.symmetric(
    horizontal: space14,
    vertical: space8,
  );
  static const EdgeInsets tagPadding = EdgeInsets.symmetric(
    horizontal: space8,
    vertical: space3,
  );
  static const EdgeInsets countBadgePadding = EdgeInsets.symmetric(
    horizontal: space6,
    vertical: space2,
  );
  static const EdgeInsets progressLabelPadding = EdgeInsets.symmetric(
    horizontal: space10,
    vertical: space4,
  );
  static const EdgeInsets iconButtonPadding = EdgeInsets.all(space5);
  static const EdgeInsets priorityChipPadding = EdgeInsets.symmetric(
    vertical: space10,
  );
  static const EdgeInsets dateItemPadding = EdgeInsets.symmetric(
    vertical: space14,
  );
  static const EdgeInsets emptyStatePadding = EdgeInsets.symmetric(
    vertical: space40,
  );
  static const EdgeInsets dividerVerticalPadding = EdgeInsets.symmetric(
    vertical: space16,
  );
  static const EdgeInsets logoutButtonPadding = EdgeInsets.symmetric(
    vertical: space14,
  );
  static const EdgeInsets avatarRingPadding = EdgeInsets.all(space2);
  static const EdgeInsets horizontalBottomSheetPadding = EdgeInsets.fromLTRB(
    space24,
    space14,
    space24,
    space24,
  );
  static const EdgeInsets taskCardMargin = EdgeInsets.only(bottom: space12);
  static const EdgeInsets chipMargin = EdgeInsets.only(right: space8);
  static const EdgeInsets dragHandleMargin = EdgeInsets.only(bottom: space18);
  static const EdgeInsets checkboxMargin = EdgeInsets.only(top: space2);
}
