/// Static helpers for common string operations.
///
/// Every method is null-safe and never throws for ordinary input: empty
/// strings are returned unchanged rather than causing errors.
abstract final class StringUtils {
  static final RegExp _whitespace = RegExp(r'\s+');
  static final RegExp _wordBoundary = RegExp(r'[\s_\-]+');
  static final RegExp _camelHump = RegExp(r'([a-z0-9])([A-Z])');
  static final RegExp _email = RegExp(
    r"^[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+$",
  );

  /// Upper-cases the first character and leaves the rest unchanged.
  ///
  /// ```dart
  /// StringUtils.capitalize('hello flutter'); // 'Hello flutter'
  /// StringUtils.capitalize('');              // ''
  /// ```
  static String capitalize(String input) {
    if (input.isEmpty) return input;
    return input[0].toUpperCase() + input.substring(1);
  }

  /// Capitalizes every word and lower-cases the rest of each word.
  ///
  /// Runs of whitespace are collapsed to a single space and the result is
  /// trimmed.
  ///
  /// ```dart
  /// StringUtils.toTitleCase('hello   FLUTTER world'); // 'Hello Flutter World'
  /// ```
  static String toTitleCase(String input) {
    return input
        .trim()
        .split(_whitespace)
        .where((word) => word.isNotEmpty)
        .map((word) => capitalize(word.toLowerCase()))
        .join(' ');
  }

  /// Converts `camelCase`, `kebab-case` or spaced words to `snake_case`.
  ///
  /// ```dart
  /// StringUtils.toSnakeCase('userFirstName'); // 'user_first_name'
  /// StringUtils.toSnakeCase('Hello World');   // 'hello_world'
  /// ```
  static String toSnakeCase(String input) {
    return _words(input).map((w) => w.toLowerCase()).join('_');
  }

  /// Converts `snake_case`, `kebab-case` or spaced words to `camelCase`.
  ///
  /// ```dart
  /// StringUtils.toCamelCase('user_first_name'); // 'userFirstName'
  /// StringUtils.toCamelCase('Hello World');     // 'helloWorld'
  /// ```
  static String toCamelCase(String input) {
    final words = _words(input).map((w) => w.toLowerCase()).toList();
    if (words.isEmpty) return '';
    return words.first + words.skip(1).map(capitalize).join();
  }

  /// Shortens [input] to at most [maxLength] characters, ending with
  /// [ellipsis] when text was removed.
  ///
  /// The ellipsis counts towards [maxLength]. Throws an [ArgumentError] if
  /// [maxLength] is negative.
  ///
  /// ```dart
  /// StringUtils.truncate('Hello Flutter', 8); // 'Hello...'
  /// StringUtils.truncate('Hi', 8);            // 'Hi'
  /// ```
  static String truncate(
    String input,
    int maxLength, {
    String ellipsis = '...',
  }) {
    if (maxLength < 0) {
      throw ArgumentError.value(maxLength, 'maxLength', 'must not be negative');
    }
    if (input.length <= maxLength) return input;
    if (maxLength <= ellipsis.length) return input.substring(0, maxLength);
    return input.substring(0, maxLength - ellipsis.length) + ellipsis;
  }

  /// Returns `true` when [input] is `null`, empty, or only whitespace.
  ///
  /// ```dart
  /// StringUtils.isBlank(null);  // true
  /// StringUtils.isBlank('   '); // true
  /// StringUtils.isBlank(' a '); // false
  /// ```
  static bool isBlank(String? input) => input == null || input.trim().isEmpty;

  /// Returns `true` when [input] looks like a valid email address.
  ///
  /// This is a practical format check, not a guarantee that the mailbox
  /// exists.
  ///
  /// ```dart
  /// StringUtils.isValidEmail('dev@example.com'); // true
  /// StringUtils.isValidEmail('dev@');            // false
  /// ```
  static bool isValidEmail(String input) => _email.hasMatch(input.trim());

  static bool isValidMobile(String input) => _email.hasMatch(input.trim());

  static Iterable<String> _words(String input) {
    return input
        .replaceAllMapped(_camelHump, (m) => '${m[1]} ${m[2]}')
        .trim()
        .split(_wordBoundary)
        .where((word) => word.isNotEmpty);
  }
}
