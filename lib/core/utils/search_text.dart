abstract final class SearchText {
  static final RegExp _separators = RegExp(r'[\s\-_.]+');

  static String _normalise(String text) =>
      text.toLowerCase().replaceAll(_separators, '');

  /// Ignores case, spaces and punctuation: "pl 2" finds "PL-2".
  static bool contains(String text, String search) =>
      _normalise(text).contains(_normalise(search));
}
