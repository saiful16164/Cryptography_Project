// Sanity tests for the pure-Dart algorithm implementations.
import 'package:flutter_test/flutter_test.dart';

import 'package:cyptography_project/algorithms/aes_cipher.dart';
import 'package:cyptography_project/algorithms/caesar.dart';
import 'package:cyptography_project/algorithms/elgamal.dart';
import 'package:cyptography_project/algorithms/hill.dart';
import 'package:cyptography_project/algorithms/playfair.dart';
import 'package:cyptography_project/algorithms/rsa.dart';
import 'package:cyptography_project/algorithms/vigenere.dart';

void main() {
  test('Caesar roundtrip', () {
    const text = 'Hello, World!';
    final enc = Caesar.encrypt(text, 7);
    final dec = Caesar.decrypt(enc, 7);
    expect(dec, text);
  });

  test('Vigenère roundtrip', () {
    const text = 'ATTACKATDAWN';
    const key = 'LEMON';
    final enc = Vigenere.encrypt(text, key);
    final dec = Vigenere.decrypt(enc, key);
    expect(dec, text);
  });

  test('Hill roundtrip with invertible 2×2 key', () {
    const text = 'TESTMESSAGE';
    final key = Hill.parseMatrix('3 3; 2 5');
    final enc = Hill.encrypt(text, key);
    final dec = Hill.decrypt(enc, key)!;
    // X is appended to pad to a multiple of the matrix size.
    expect(dec, 'TESTMESSAGEX');
  });

  test('Hill rejects non-invertible matrix', () {
    final key = Hill.parseMatrix('2 4; 1 2'); // det = 0
    final inv = Hill.inverse(key);
    expect(inv, isNull);
  });

  test('Playfair roundtrip', () {
    const text = 'HIDETHEGOLDINTHETREESTUMP';
    const key = 'MONARCH';
    final enc = Playfair.encrypt(text, key);
    final dec = Playfair.decrypt(enc, key);
    // Playfair decrypts to the padded plaintext, original with X fillers.
    expect(dec.length, text.length.isEven ? text.length : text.length + 1);
    // Re-encrypting should recover the original ciphertext.
    final reenc = Playfair.encrypt(dec, key);
    expect(reenc, enc);
  });

  test('AES encrypt/decrypt roundtrip', () {
    const key = 'sixteenbytekey!!'; // 16 bytes
    const plaintext = 'hello AES!';
    final enc = AesCipher.encrypt(plaintext, key);
    final dec = AesCipher.decrypt(enc, key);
    expect(dec, plaintext);
  });

  test('RSA key generation and roundtrip', () {
    final result = Rsa.run(BigInt.from(61), BigInt.from(53), BigInt.from(42));
    expect(result.encrypted, isNot(BigInt.from(42)));
    expect(result.decrypted, BigInt.from(42));
    expect(result.keys.n, BigInt.from(61 * 53));
    expect(result.keys.d, isNot(BigInt.zero));
  });

  test('ElGamal roundtrip', () {
    final result = ElGamal.run(
      BigInt.from(467),
      BigInt.from(2),
      BigInt.from(127),
      BigInt.from(100),
      BigInt.from(53),
    );
    expect(result.decrypted, BigInt.from(100));
  });
}