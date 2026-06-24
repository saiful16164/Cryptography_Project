// Educational ElGamal implementation using `BigInt` over a prime field.
//
// Not constant-time; meant only for classroom demonstrations.
import 'dart:math';

class ElGamalStep {
  final String label;
  final String value;
  const ElGamalStep(this.label, this.value);
}

class ElGamalResult {
  final BigInt publicKey;     // y = g^x mod p
  final BigInt ciphertextC1; // c1 = g^k mod p
  final BigInt ciphertextC2; // c2 = m * y^k mod p
  final BigInt decrypted;     // recovered message
  final List<ElGamalStep> steps;
  const ElGamalResult(
    this.publicKey,
    this.ciphertextC1,
    this.ciphertextC2,
    this.decrypted,
    this.steps,
  );
}

class ElGamal {
  static bool isPrime(BigInt n, {int iterations = 20}) {
    if (n < BigInt.two) return false;
    if (n == BigInt.two || n == BigInt.from(3)) return true;
    if (n.isEven) return false;

    BigInt d = n - BigInt.one;
    int r = 0;
    while (d.isEven) {
      d >>= 1;
      r++;
    }

    final rng = Random.secure();
    for (int i = 0; i < iterations; i++) {
      final a = _randomInRange(BigInt.two, n - BigInt.two, rng);
      BigInt x = a.modPow(d, n);
      if (x == BigInt.one || x == n - BigInt.one) continue;
      bool cont = false;
      for (int j = 0; j < r - 1; j++) {
        x = x.modPow(BigInt.two, n);
        if (x == n - BigInt.one) {
          cont = true;
          break;
        }
      }
      if (!cont) return false;
    }
    return true;
  }

  static BigInt _randomInRange(BigInt min, BigInt max, Random rng) {
    final range = max - min + BigInt.one;
    final bytes = (range.bitLength + 7) ~/ 8;
    while (true) {
      final rand = _randomBigInt(bytes, rng);
      if (rand < range) return min + rand;
    }
  }

  static BigInt _randomBigInt(int byteCount, Random rng) {
    final bytes = List<int>.generate(byteCount, (_) => rng.nextInt(256));
    return BigInt.parse(
      '0x${bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join()}',
    );
  }

  /// Modular inverse of [a] mod [m].
  static BigInt? modInverse(BigInt a, BigInt m) {
    if (m == BigInt.one) return BigInt.zero;
    BigInt m0 = m;
    BigInt y = BigInt.zero;
    BigInt x = BigInt.one;
    BigInt aa = a % m;
    if (aa < BigInt.zero) aa += m;
    while (aa > BigInt.one) {
      final q = aa ~/ m;
      final t = m;
      m = aa % m;
      aa = t;
      final t2 = y;
      y = x - q * y;
      x = t2;
    }
    if (x < BigInt.zero) x += m0;
    return x;
  }

  /// Performs ElGamal key generation, encryption of [m], and decryption.
  static ElGamalResult run(BigInt p, BigInt g, BigInt x, BigInt m, BigInt k) {
    final steps = <ElGamalStep>[];
    if (!isPrime(p)) {
      throw const FormatException('p must be prime.');
    }
    if (g <= BigInt.one || g >= p) {
      throw const FormatException('g must satisfy 1 < g < p.');
    }
    if (x <= BigInt.one || x >= p - BigInt.one) {
      throw const FormatException('x must satisfy 1 < x < p-1.');
    }
    if (k <= BigInt.zero || k >= p - BigInt.one) {
      throw const FormatException('k must satisfy 0 < k < p-1.');
    }
    if (m <= BigInt.zero || m >= p) {
      throw const FormatException('m must satisfy 0 < m < p.');
    }

    final y = g.modPow(x, p);
    final c1 = g.modPow(k, p);
    final s = y.modPow(k, p);            // shared secret
    final c2 = (m * s) % p;

    final sInv = modInverse(s, p)!;
    final mRec = (c2 * sInv) % p;

    steps.add(const ElGamalStep('p (prime)', ''));
    steps.add(ElGamalStep('p', p.toString()));
    steps.add(ElGamalStep('g', g.toString()));
    steps.add(ElGamalStep('x (private)', x.toString()));
    steps.add(ElGamalStep('y = gˣ mod p (public)', y.toString()));
    steps.add(ElGamalStep('k (ephemeral)', k.toString()));
    steps.add(ElGamalStep('c1 = gᵏ mod p', c1.toString()));
    steps.add(ElGamalStep('s = yᵏ mod p', s.toString()));
    steps.add(ElGamalStep('c2 = m·s mod p', c2.toString()));
    steps.add(ElGamalStep('s⁻¹ mod p', sInv.toString()));
    steps.add(ElGamalStep('m = c2·s⁻¹ mod p', mRec.toString()));

    return ElGamalResult(y, c1, c2, mRec, steps);
  }
}
