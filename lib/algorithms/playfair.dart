/// Playfair cipher using a 5×5 key table built from [keyword].
/// I and J share the same cell. Only uppercase letters A–Z (no J) are
/// processed; other characters are dropped.
class Playfair {
  static const int size = 5;
  static const String alphabet = 'ABCDEFGHIKLMNOPQRSTUVWXYZ'; // no J

  /// Builds the 5×5 table from [keyword]. Letters of the keyword come
  /// first (deduped, treating J as I), then the remaining alphabet.
  static List<List<String>> buildTable(String keyword) {
    final seen = <String>{};
    final sequence = StringBuffer();
    for (final ch in keyword.toUpperCase().split('')) {
      if (!RegExp(r'^[A-Z]$').hasMatch(ch)) continue;
      final letter = ch == 'J' ? 'I' : ch;
      if (seen.add(letter)) sequence.write(letter);
    }
    for (final ch in alphabet.split('')) {
      if (seen.add(ch)) sequence.write(ch);
    }
    final flat = sequence.toString().split('');
    return List.generate(
      size,
      (i) => List.generate(size, (j) => flat[i * size + j]),
    );
  }

  /// Locates [letter] in [table], returning `(row, col)`. Returns null
  /// if not found.
  static (int, int)? findCell(List<List<String>> table, String letter) {
    for (int r = 0; r < size; r++) {
      for (int c = 0; c < size; c++) {
        if (table[r][c] == letter) return (r, c);
      }
    }
    return null;
  }

  /// Splits the cleaned plaintext into digraphs, padding with 'X' when
  /// a pair would contain the same letter.
  static List<String> digraphs(String text) {
    final cleaned = text
        .toUpperCase()
        .replaceAll(RegExp(r'[^A-Z]'), '')
        .replaceAll('J', 'I');
    final out = <String>[];
    int i = 0;
    while (i < cleaned.length) {
      final a = cleaned[i];
      if (i + 1 >= cleaned.length) {
        out.add('$a${a == 'X' ? 'Q' : 'X'}');
        i++;
        continue;
      }
      final b = cleaned[i + 1];
      if (a == b) {
        final filler = a == 'X' ? 'Q' : 'X';
        out.add('$a$filler');
        i++;
      } else {
        out.add('$a$b');
        i += 2;
      }
    }
    return out;
  }

  /// Encrypts [plaintext] with [keyword]. Sign +1 = encrypt, -1 = decrypt.
  static String _transform(String text, String keyword, int sign) {
    if (keyword.trim().isEmpty) {
      throw const FormatException('Keyword cannot be empty.');
    }
    final table = buildTable(keyword);
    final pairs = digraphs(text);
    final out = StringBuffer();
    for (final pair in pairs) {
      final a = pair[0];
      final b = pair[1];
      final posA = findCell(table, a);
      final posB = findCell(table, b);
      if (posA == null || posB == null) {
        throw StateError('Invalid digraph: $pair');
      }
      final (r1, c1) = posA;
      final (r2, c2) = posB;
      String na, nb;
      if (r1 == r2) {
        // Same row → shift columns
        na = table[r1][(c1 + sign + size) % size];
        nb = table[r2][(c2 + sign + size) % size];
      } else if (c1 == c2) {
        // Same column → shift rows
        na = table[(r1 + sign + size) % size][c1];
        nb = table[(r2 + sign + size) % size][c2];
      } else {
        // Rectangle → swap columns
        na = table[r1][c2];
        nb = table[r2][c1];
      }
      out.write(na);
      out.write(nb);
    }
    return out.toString();
  }

  static String encrypt(String plaintext, String keyword) =>
      _transform(plaintext, keyword, 1);

  static String decrypt(String ciphertext, String keyword) =>
      _transform(ciphertext, keyword, -1);
}
