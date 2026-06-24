import 'dart:convert';
import 'dart:typed_data';

import 'package:encrypt/encrypt.dart' as enc;

/// AES-128 ECB encryption wrapper using the `encrypt` package.
///
/// The key must be exactly 16 bytes (AES-128). Inputs are accepted as
/// either UTF-8 text or a hex string (prefixed with `0x` or 64 hex chars).
class AesCipher {
  /// Number of rounds used by AES-128.
  static const int rounds = 10;

  /// Resolves a user-supplied key string into exactly 16 bytes. Plain
  /// text keys are padded with zeros or truncated as needed.
  static Uint8List _resolveKey(String keyInput) {
    final cleaned = keyInput.trim();
    Uint8List bytes;
    if (RegExp(r'^[0-9A-Fa-f]{32}$').hasMatch(cleaned)) {
      // Already 32 hex chars = 16 bytes
      bytes = Uint8List.fromList(
        List.generate(16, (i) => int.parse(cleaned.substring(i * 2, i * 2 + 2), radix: 16)),
      );
    } else {
      final raw = utf8.encode(cleaned);
      bytes = Uint8List(16);
      for (int i = 0; i < 16; i++) {
        bytes[i] = i < raw.length ? raw[i] : 0;
      }
    }
    return bytes;
  }

  /// Encrypts [plaintext] using AES-128 ECB. Returns base64 ciphertext.
  static String encrypt(String plaintext, String keyInput) {
    final keyBytes = _resolveKey(keyInput);
    final key = enc.Key(keyBytes);
    final encrypter = enc.Encrypter(
      enc.AES(key, mode: enc.AESMode.ecb, padding: 'PKCS7'),
    );
    final encrypted = encrypter.encrypt(plaintext, iv: enc.IV(Uint8List(16)));
    return encrypted.base64;
  }

  /// Decrypts a base64 or hex [ciphertext] using AES-128 ECB.
  static String decrypt(String ciphertext, String keyInput) {
    final keyBytes = _resolveKey(keyInput);
    final key = enc.Key(keyBytes);
    final encrypter = enc.Encrypter(
      enc.AES(key, mode: enc.AESMode.ecb, padding: 'PKCS7'),
    );
    final cleaned = ciphertext.trim();
    if (RegExp(r'^[0-9A-Fa-f]+$').hasMatch(cleaned) &&
        cleaned.length % 2 == 0) {
      final hexBytes = Uint8List.fromList(_hexToBytes(cleaned));
      return encrypter.decrypt(
        enc.Encrypted(hexBytes),
        iv: enc.IV(Uint8List(16)),
      );
    }
    return encrypter.decrypt64(cleaned);
  }

  static List<int> _hexToBytes(String hex) {
    return List.generate(
      hex.length ~/ 2,
      (i) => int.parse(hex.substring(i * 2, i * 2 + 2), radix: 16),
    );
  }
}
