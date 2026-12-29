/// Date-only formatting used across the app.
abstract final class AppDates {
  static String _two(int n) => n.toString().padLeft(2, '0');

  /// `2026-12-28`, as shown in tables.
  static String iso(DateTime d) => '${d.year}-${_two(d.month)}-${_two(d.day)}';

  /// `28-12-2026`, as shown in date inputs.
  static String input(DateTime d) =>
      '${_two(d.day)}-${_two(d.month)}-${d.year}';

  static bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
