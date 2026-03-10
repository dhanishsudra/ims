import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';

/// Inventra Design System — Linear-inspired, bold & professional
/// Dark canvas + high-contrast surfaces + sharp accent colors


class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'Sora',
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.indigo,
        secondary: AppColors.emerald,
        surface: AppColors.surface1,
        error: AppColors.rose,
        onPrimary: Colors.white,
        onSurface: AppColors.text0,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.text0,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.light,
          statusBarColor: Colors.transparent,
        ),
        titleTextStyle: TextStyle(
          fontFamily: 'Sora',
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.text0,
          letterSpacing: -0.4,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface1,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.indigo,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          textStyle: const TextStyle(
            fontFamily: 'Sora',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.1,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.text0,
          side: const BorderSide(color: AppColors.border),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          textStyle: const TextStyle(
            fontFamily: 'Sora',
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface3,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.borderFocus, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.rose),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        hintStyle: const TextStyle(color: AppColors.text3, fontSize: 14, fontFamily: 'Sora'),
        labelStyle: const TextStyle(color: AppColors.text2, fontSize: 13, fontFamily: 'Sora'),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: 0,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        titleTextStyle: const TextStyle(
          fontFamily: 'Sora',
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: AppColors.text0,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surface2,
        contentTextStyle: const TextStyle(fontFamily: 'Sora', fontSize: 13, color: AppColors.text0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        behavior: SnackBarBehavior.floating,
      ),
      textTheme: const TextTheme(
        displayLarge:  TextStyle(fontFamily: 'Sora', fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.text0, letterSpacing: -1.2),
        displayMedium: TextStyle(fontFamily: 'Sora', fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.text0, letterSpacing: -0.8),
        headlineLarge: TextStyle(fontFamily: 'Sora', fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.text0, letterSpacing: -0.6),
        headlineMedium:TextStyle(fontFamily: 'Sora', fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text0, letterSpacing: -0.4),
        headlineSmall: TextStyle(fontFamily: 'Sora', fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.text0, letterSpacing: -0.2),
        titleLarge:    TextStyle(fontFamily: 'Sora', fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text0),
        titleMedium:   TextStyle(fontFamily: 'Sora', fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text0),
        titleSmall:    TextStyle(fontFamily: 'Sora', fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text1),
        bodyLarge:     TextStyle(fontFamily: 'Sora', fontSize: 15, fontWeight: FontWeight.w400, color: AppColors.text0, height: 1.55),
        bodyMedium:    TextStyle(fontFamily: 'Sora', fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.text1, height: 1.5),
        bodySmall:     TextStyle(fontFamily: 'Sora', fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.text2, height: 1.4),
        labelLarge:    TextStyle(fontFamily: 'Sora', fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text0, letterSpacing: 0.1),
        labelMedium:   TextStyle(fontFamily: 'Sora', fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.text2, letterSpacing: 0.6),
        labelSmall:    TextStyle(fontFamily: 'Sora', fontSize: 10, fontWeight: FontWeight.w500, color: AppColors.text3, letterSpacing: 0.8),
      ),
    );
  }
}

/// Reusable status badge widget
class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  final Color bgColor;

  const StatusBadge({super.key, required this.label, required this.color, required this.bgColor});

  factory StatusBadge.inStock(int qty) => StatusBadge(
    label: '$qty in stock', color: AppColors.emerald, bgColor: AppColors.emeraldDim,
  );
  factory StatusBadge.lowStock(int qty) => StatusBadge(
    label: '$qty — low', color: AppColors.amber, bgColor: AppColors.amberDim,
  );
  factory StatusBadge.outOfStock() => const StatusBadge(
    label: 'Out of stock', color: AppColors.rose, bgColor: AppColors.roseDim,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: TextStyle(
        fontFamily: 'Sora', fontSize: 11, fontWeight: FontWeight.w600, color: color,
      )),
    );
  }
}

/// Thin horizontal rule
class AppDivider extends StatelessWidget {
  const AppDivider({super.key});
  @override
  Widget build(BuildContext context) =>
      const Divider(height: 1, thickness: 1, color: AppColors.border);
}
