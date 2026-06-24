// Toy educational RSA implementation using `BigInt`.
//
// Not suitable for production — meant only to illustrate the algorithm
// step-by-step. Inputs are two primes p, q and an integer message m
// with 0 ≤ m < n.
import 'dart:math';

class RsaKeyPair {
  final BigInt n;
  final BigInt e;
  final BigInt d;
  const RsaKeyPair(this.n, this.e, this.d);
}

class RsaStep {
  final String label;
  final String value;
  const RsaStep(this.label, this.value);
}

class RsaResult {
  final RsaKeyPair keys;
  final List<RsaStep> steps;
  final BigInt encrypted;
  final BigInt decrypted;
  const RsaResult(this.keys, this.steps, this.encrypted, this.decrypted);
}

class Rsa {
  /// Miller-Rabin probabilistic primality test for BigInt.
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

  static BigInt gcd(BigInt a, BigInt b) {
    while (b != BigInt.zero) {
      final t = b;
      b = a % b;
      a = t;
    }
    return a;
  }

  static BigInt? modInverse(BigInt a, BigInt m) {
    if (gcd(a, m) != BigInt.one) return null;
    BigInt m0 = m;
    BigInt y = BigInt.zero;
    BigInt x = BigInt.one;
    if (m == BigInt.one) return BigInt.zero;
    while (a > BigInt.one) {
      final q = a ~/ m;
      final t = m;
      m = a % m;
      a = t;
      final t2 = y;
      y = x - q * y;
      x = t2;
    }
    if (x < BigInt.zero) x += m0;
    return x;
  }

  /// Builds an RSA key pair from two primes and returns the full step list
  /// along with encrypted / decrypted versions of [message].
  static RsaResult run(BigInt p, BigInt q, BigInt message) {
    final steps = <RsaStep>[];
    steps.add(RsaStep('p', p.toString()));
    steps.add(RsaStep('q', q.toString()));

    if (!isPrime(p)) {
      throw const FormatException('p must be prime.');
    }
    if (!isPrime(q)) {
      throw const FormatException('q must be prime.');
    }
    if (p == q) {
      throw const FormatException('p and q must be distinct.');
    }

    final n = p * q;
    final phi = (p - BigInt.one) * (q - BigInt.one);
    steps.add(RsaStep('n = p·q', n.toString()));
    steps.add(RsaStep('φ(n) = (p-1)(q-1)', phi.toString()));

    BigInt e = BigInt.from(65537);
    if (e >= phi) {
      e = BigInt.from(3);
    }
    while (gcd(e, phi) != BigInt.one) {
      e += BigInt.two;
      if (e >= phi) {
        throw StateError('Could not find a valid public exponent.');
      }
    }
    final d = modInverse(e, phi)!;
    steps.add(RsaStep('e (public)', e.toString()));
    steps.add(RsaStep('d (private)', d.toString()));

    if (message < BigInt.zero || message >= n) {
      throw FormatException(
        'Message must satisfy 0 ≤ m < n (= $n).',
      );
    }
    final c = message.modPow(e, n);
    final m = c.modPow(d, n);
    steps.add(RsaStep('ciphertext c = mᵉ mod n', c.toString()));
    steps.add(RsaStep('decrypted m = cᵈ mod n', m.toString()));

    return RsaResult(
      RsaKeyPair(n, e, d),
      steps,
      c,
      m,
    );
  }
}
