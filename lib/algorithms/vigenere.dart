/// Vigenère cipher over the 26-letter English alphabet.
///
/// Non-letter characters are preserved and the keyword repeats
/// across only the letter positions.
class Vigenere {
  static String _clean(String s) => s.toUpperCase().replaceAll(
        RegExp(r'[^A-Z]'),
        '',
      );

  /// Encrypts [plaintext] with [keyword]. The sign parameter is +1 for
  /// encryption and -1 for decryption.
  static String _transform(String text, String keyword, int sign) {
    final key = _clean(keyword);
    if (key.isEmpty) {
      throw const FormatException('Keyword must contain at least one letter.');
    }
    final out = StringBuffer();
    int j = 0;
    for (final ch in text.split('')) {
      final upper = ch.toUpperCase();
      if (RegExp(r'^[A-Z]$').hasMatch(upper)) {
        final p = upper.codeUnitAt(0) - 'A'.codeUnitAt(0);
        final k = key.codeUnitAt(j % key.length) - 'A'.codeUnitAt(0);
        final c = ((p + sign * k) % 26 + 26) % 26;
        final newCh = String.fromCharCode(c + 'A'.codeUnitAt(0));
        out.write(ch == upper ? newCh : newCh.toLowerCase());
        j++;
      } else {
        out.write(ch);
      }
    }
    return out.toString();
  }

  static String encrypt(String plaintext, String keyword) =>
      _transform(plaintext, keyword, 1);

  static String decrypt(String ciphertext, String keyword) =>
      _transform(ciphertext, keyword, -1);
}
