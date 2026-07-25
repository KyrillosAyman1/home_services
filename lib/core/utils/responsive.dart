import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';

class Responsive {
  const Responsive._();

  static double horizontalPadding(BuildContext context) {
    return MediaQuery.sizeOf(context).width >= 600
        ? AppDimensions.tabletHorizontalPadding
        : 20;
  }

  static Widget maxWidth({required Widget child}) {
    return Center(
      child: ConstrainedBox(
        constraints:
            const BoxConstraints(maxWidth: AppDimensions.mobileMaxWidth),
        child: child,
      ),
    );
  }
}
