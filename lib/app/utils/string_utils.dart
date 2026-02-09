/// Utility functions for string manipulation and validation
class StringUtils {
  /// Check if string is null or empty
  static bool isNullOrEmpty(String? str) {
    return str == null || str.isEmpty;
  }

  /// Check if string is null, empty, or contains only whitespace
  static bool isNullOrWhiteSpace(String? str) {
    return str == null || str.trim().isEmpty;
  }

  /// Capitalize first letter of string
  static String capitalize(String str) {
    if (isNullOrEmpty(str)) return str;
    return str[0].toUpperCase() + str.substring(1).toLowerCase();
  }

  /// Capitalize first letter of each word
  static String capitalizeWords(String str) {
    if (isNullOrEmpty(str)) return str;
    return str.split(' ').map((word) => capitalize(word)).join(' ');
  }

  /// Convert string to camel case
  static String toCamelCase(String str) {
    if (isNullOrEmpty(str)) return str;
    final words = str.split(RegExp(r'[_\s]+'));
    final camelCase =
        words[0].toLowerCase() +
        words.sublist(1).map((word) => capitalize(word)).join('');
    return camelCase;
  }

  /// Convert string to snake case
  static String toSnakeCase(String str) {
    if (isNullOrEmpty(str)) return str;
    return str
        .replaceAllMapped(
          RegExp(r'([A-Z])'),
          (match) => '_${match.group(1)!.toLowerCase()}',
        )
        .toLowerCase();
  }

  /// Truncate string to specified length with ellipsis
  static String truncate(String str, int maxLength, {String suffix = '...'}) {
    if (str.length <= maxLength) return str;
    return str.substring(0, maxLength - suffix.length) + suffix;
  }

  /// Remove all whitespace from string
  static String removeWhitespace(String str) {
    return str.replaceAll(RegExp(r'\s+'), '');
  }

  /// Check if string is a valid email
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+');
    return emailRegex.hasMatch(email);
  }

  /// Check if string is a valid phone number (basic validation)
  static bool isValidPhoneNumber(String phone) {
    final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]+$');
    return phoneRegex.hasMatch(phone) && phone.length >= 10;
  }

  /// Check if string contains only digits
  static bool isNumeric(String str) {
    return RegExp(r'^\d+$').hasMatch(str);
  }

  /// Check if string contains only alphabetic characters
  static bool isAlphabetic(String str) {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(str);
  }

  /// Check if string contains only alphanumeric characters
  static bool isAlphanumeric(String str) {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(str);
  }

  /// Extract numbers from string
  static String extractNumbers(String str) {
    return str.replaceAll(RegExp(r'[^0-9]'), '');
  }

  /// Extract letters from string
  static String extractLetters(String str) {
    return str.replaceAll(RegExp(r'[^a-zA-Z]'), '');
  }

  /// Reverse string
  static String reverse(String str) {
    return String.fromCharCodes(str.runes.toList().reversed);
  }

  /// Count occurrences of substring in string
  static int countOccurrences(String str, String substring) {
    int count = 0;
    int index = 0;
    while ((index = str.indexOf(substring, index)) != -1) {
      count++;
      index += substring.length;
    }
    return count;
  }

  /// Remove special characters from string
  static String removeSpecialCharacters(String str) {
    return str.replaceAll(RegExp(r'[^\w\s]'), '');
  }

  /// Generate random string of specified length
  static String generateRandomString(int length) {
    const chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = StringBuffer();
    for (int i = 0; i < length; i++) {
      random.write(
        chars[(DateTime.now().millisecondsSinceEpoch % chars.length)],
      );
    }
    return random.toString();
  }

  /// Check if string starts with any of the given prefixes
  static bool startsWithAny(String str, List<String> prefixes) {
    return prefixes.any((prefix) => str.startsWith(prefix));
  }

  /// Check if string ends with any of the given suffixes
  static bool endsWithAny(String str, List<String> suffixes) {
    return suffixes.any((suffix) => str.endsWith(suffix));
  }

  /// Split string by multiple delimiters
  static List<String> splitByDelimiters(String str, List<String> delimiters) {
    String pattern = delimiters.map(RegExp.escape).join('|');
    return str.split(RegExp(pattern));
  }

  /// Format phone number (basic US format)
  static String formatPhoneNumber(String phone) {
    final cleaned = extractNumbers(phone);
    if (cleaned.length == 10) {
      return '(${cleaned.substring(0, 3)}) ${cleaned.substring(3, 6)}-${cleaned.substring(6)}';
    } else if (cleaned.length == 11 && cleaned.startsWith('1')) {
      return '+1 (${cleaned.substring(1, 4)}) ${cleaned.substring(4, 7)}-${cleaned.substring(7)}';
    }
    return phone;
  }

  /// Mask sensitive information (e.g., credit card numbers)
  static String maskString(
    String str, {
    int visibleStart = 4,
    int visibleEnd = 4,
    String maskChar = '*',
  }) {
    if (str.length <= visibleStart + visibleEnd) return str;
    final start = str.substring(0, visibleStart);
    final end = str.substring(str.length - visibleEnd);
    final maskLength = str.length - visibleStart - visibleEnd;
    final mask = maskChar * maskLength;
    return '$start$mask$end';
  }

  /// Calculate Levenshtein distance between two strings
  static int levenshteinDistance(String s1, String s2) {
    if (s1 == s2) return 0;
    if (s1.isEmpty) return s2.length;
    if (s2.isEmpty) return s1.length;

    final matrix = List.generate(
      s1.length + 1,
      (i) => List.filled(s2.length + 1, 0),
    );

    for (int i = 0; i <= s1.length; i++) {
      matrix[i][0] = i;
    }
    for (int j = 0; j <= s2.length; j++) {
      matrix[0][j] = j;
    }

    for (int i = 1; i <= s1.length; i++) {
      for (int j = 1; j <= s2.length; j++) {
        final cost = s1[i - 1] == s2[j - 1] ? 0 : 1;
        matrix[i][j] = [
          matrix[i - 1][j] + 1,
          matrix[i][j - 1] + 1,
          matrix[i - 1][j - 1] + cost,
        ].reduce((a, b) => a < b ? a : b);
      }
    }

    return matrix[s1.length][s2.length];
  }
}
