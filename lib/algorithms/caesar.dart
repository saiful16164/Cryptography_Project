/// Pure-Dart implementation of the Caesar (shift) cipher.
///
/// Works on the 26-letter English alphabet. Non-letter characters are
/// preserved unchanged. The shift is taken modulo 26.
class Caesar {
  static const String alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

  /// Returns the shifted text. Use a negative [shift] to decrypt.
  static String shift(String input, int shift) {
    final s = shift % 26;
    final out = StringBuffer();
    for (final ch in input.split('')) {
      final upper = ch.toUpperCase();
      final idx = alphabet.indexOf(upper);
      if (idx == -1) {
        out.write(ch);
        continue;
      }
      final newIdx = (idx + s) % 26;
      final newCh = alphabet[newIdx];
      out.write(ch == upper ? newCh : newCh.toLowerCase());
    }
    return out.toString();
  }

  static String encrypt(String plaintext, int k) => shift(plaintext, k);
  static String decrypt(String ciphertext, int k) => shift(ciphertext, -k);
}
