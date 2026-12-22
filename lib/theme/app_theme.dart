import 'package:material_ui/material_ui.dart';

class AppColors {
  const AppColors._();

  // Brand Education Royal Blue (strong, calm, trustworthy curved header & primary CTA)
  static const Color brand = Color(0xFF1A56A0);
  static const Color brandDark = Color(0xFF123F78);
  static const Color brandSoft = Color(0xFFEAF2FC);

  // Semantic action colors matching the crisp super-app style
  static const Color income = Color(0xFF2E7D32);
  static const Color incomeBright = Color(0xFF388E3C);
  static const Color incomeSoft = Color(0xFFE8F5E9);

  static const Color expense = Color(0xFFE53935);
  static const Color expenseSoft = Color(0xFFFFEBEE);

  static const Color due = Color(0xFFF57C00);
  static const Color dueSoft = Color(0xFFFFF3E0);

  // Feature pastel card tokens
  static const Color skyBlue = Color(0xFF1E88E5);
  static const Color skyBlueSoft = Color(0xFFEBF5FF);
  static const Color skyBlueBorder = Color(0xFFBBDEFB);

  static const Color amber = Color(0xFFF59E0B);
  static const Color amberSoft = Color(0xFFFFF7E6);
  static const Color amberBorder = Color(0xFFFDE6B8);

  static const Color teal = Color(0xFF00897B);
  static const Color tealSoft = Color(0xFFE6F6F4);
  static const Color tealBorder = Color(0xFFB2DFDB);

  static const Color purple = Color(0xFF7E57C2);
  static const Color purpleSoft = Color(0xFFF3EBF9);

  static const Color rose = Color(0xFFE53955);
  static const Color roseSoft = Color(0xFFFDECEF);

  static const Color cyan = Color(0xFF0097A7);
  static const Color cyanSoft = Color(0xFFE0F7FA);

  static const Color indigo = Color(0xFF3949AB);
  static const Color indigoSoft = Color(0xFFE8EAF6);

  // Surfaces & Typography
  static const Color background = Color(0xFFF2F4F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFEAEEF3);

  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF5B6472);
  static const Color textMuted = Color(0xFF8C95A4);
}

class AppShadows {
  const AppShadows._();

  static List<BoxShadow> get card => [
        BoxShadow(
          color: const Color(0xFF0F172A).withValues(alpha: 0.055),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ];

  static List<BoxShadow> get softButton => [
        BoxShadow(
          color: const Color(0xFF0F172A).withValues(alpha: 0.12),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ];

  static List<BoxShadow> get bottomBar => [
        BoxShadow(
          color: const Color(0xFF0F172A).withValues(alpha: 0.08),
          blurRadius: 18,
          offset: const Offset(0, -4),
        ),
      ];
}

class AppTheme {
  const AppTheme._();

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.brand,
      primary: AppColors.brand,
      secondary: AppColors.income,
      surface: AppColors.surface,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      dividerColor: AppColors.divider,
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1E293B),
        contentTextStyle: const TextStyle(color: Colors.white, fontSize: 13.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
