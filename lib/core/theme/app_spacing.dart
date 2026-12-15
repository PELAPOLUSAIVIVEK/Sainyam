/// Centralized spacing scale. Use these instead of raw numbers in
/// EdgeInsets/SizedBox/Gap so spacing stays consistent across the app.
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  /// Standard horizontal page padding used on most screens.
  static const double pageHorizontal = md;
}
