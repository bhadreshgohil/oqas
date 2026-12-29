abstract final class Validators {
  /// Rejects empty input with [message]. Whitespace counts as empty unless
  /// [trim] is false, which suits passwords.
  static String? Function(String?) required(
    String message, {
    bool trim = true,
  }) => (value) {
    final text = trim ? value?.trim() : value;
    return (text == null || text.isEmpty) ? message : null;
  };
}
