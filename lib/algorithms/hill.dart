// Hill cipher implementation supporting 2×2 and 3×3 key matrices over
// the 26-letter English alphabet (A=0..Z=25).
class Hill {
  static const int mod = 26;

  /// Parses a key string like "1 2; 3 4" or "1 2 3;4 5 6;7 8 10" into a
  /// square matrix. Returns the matrix as a list of rows.
  static List<List<int>> parseMatrix(String raw) {
    final rows = <List<int>>[];
    for (final row in raw.split(RegExp(r'[;\n]'))) {
      final trimmed = row.trim();
      if (trimmed.isEmpty) continue;
      final cells = trimmed
          .split(RegExp(r'[\s,]+'))
          .where((e) => e.isNotEmpty)
          .map(int.parse)
          .toList();
      rows.add(cells);
    }
    if (rows.isEmpty) throw const FormatException('Key matrix is empty.');
    final n = rows.length;
    for (final r in rows) {
      if (r.length != n) {
        throw FormatException(
          'Key matrix must be square (got ${r.length}×$n).',
        );
      }
    }
    return rows;
  }

  /// Determinant of an n×n matrix over Z_26 (recursive cofactor expansion).
  static int determinant(List<List<int>> m) {
    final n = m.length;
    if (n == 1) return m[0][0] % mod;
    if (n == 2) {
      return (m[0][0] * m[1][1] - m[0][1] * m[1][0]) % mod;
    }
    int det = 0;
    for (int c = 0; c < n; c++) {
      final sub = List.generate(
        n - 1,
        (i) => List.generate(n - 1, (j) => m[i + 1][j < c ? j : j + 1]),
      );
      det += (m[0][c] *
          ((c.isEven ? 1 : -1) * determinant(sub)));
    }
    return det % mod;
  }

  /// Modular inverse of [a] mod 26. Returns null if non-invertible.
  static int? modInverse(int a) {
    a = a % mod;
    for (int x = 1; x < mod; x++) {
      if ((a * x) % mod == 1) return x;
    }
    return null;
  }

  /// Inverse of an n×n matrix mod 26, or null if not invertible.
  static List<List<int>>? inverse(List<List<int>> m) {
    final n = m.length;
    final det = determinant(m);
    final detMod = ((det % mod) + mod) % mod;
    final invDet = modInverse(detMod);
    if (invDet == null) return null;

    // Build the cofactor matrix and transpose (adjugate).
    final adj = List.generate(n, (_) => List<int>.filled(n, 0));
    for (int i = 0; i < n; i++) {
      for (int j = 0; j < n; j++) {
        final sub = List.generate(
          n - 1,
          (r) => List.generate(
            n - 1,
            (c) => m[r < i ? r : r + 1][c < j ? c : c + 1],
          ),
        );
        final cofactor = ((i + j).isEven ? 1 : -1) * determinant(sub);
        adj[j][i] = ((cofactor * invDet) % mod + mod) % mod;
      }
    }
    return adj;
  }

  /// Multiplies an n×n matrix by a length-n vector (mod 26).
  static List<int> multiply(List<List<int>> mat, List<int> vec) {
    final n = mat.length;
    final out = List<int>.filled(n, 0);
    for (int i = 0; i < n; i++) {
      int sum = 0;
      for (int j = 0; j < n; j++) {
        sum += mat[i][j] * vec[j];
      }
      out[i] = sum % mod;
    }
    return out;
  }

  /// Pads [text] so its length is a multiple of [n] using 'X'.
  static String pad(String text, int n) {
    final cleaned = text.toUpperCase().replaceAll(RegExp(r'[^A-Z]'), '');
    final rem = cleaned.length % n;
    if (rem == 0) return cleaned;
    return cleaned + ('X' * (n - rem));
  }

  /// Encrypt [plaintext] using the [key] matrix.
  static String encrypt(String plaintext, List<List<int>> key) {
    final n = key.length;
    final padded = pad(plaintext, n);
    final out = StringBuffer();
    for (int i = 0; i < padded.length; i += n) {
      final block = padded.substring(i, i + n).split('').map(
            (c) => c.codeUnitAt(0) - 'A'.codeUnitAt(0),
          ).toList();
      final result = multiply(key, block);
      for (final v in result) {
        out.write(String.fromCharCode((v % mod + mod) % mod + 'A'.codeUnitAt(0)));
      }
    }
    return out.toString();
  }

  /// Decrypt [ciphertext] using the [key] matrix.
  static String? decrypt(String ciphertext, List<List<int>> key) {
    final inv = inverse(key);
    if (inv == null) return null;
    final n = key.length;
    final cleaned = ciphertext.toUpperCase().replaceAll(RegExp(r'[^A-Z]'), '');
    if (cleaned.length % n != 0) {
      throw const FormatException(
        'Ciphertext length must be a multiple of the matrix size.',
      );
    }
    final out = StringBuffer();
    for (int i = 0; i < cleaned.length; i += n) {
      final block = cleaned.substring(i, i + n).split('').map(
            (c) => c.codeUnitAt(0) - 'A'.codeUnitAt(0),
          ).toList();
      final result = multiply(inv, block);
      for (final v in result) {
        out.write(String.fromCharCode((v % mod + mod) % mod + 'A'.codeUnitAt(0)));
      }
    }
    return out.toString();
  }
}
