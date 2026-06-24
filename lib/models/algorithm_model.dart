import 'package:flutter/material.dart';

/// Categories used to group algorithms in the sidebar.
enum AlgorithmCategory { classical, modernSymmetric, asymmetric }

extension AlgorithmCategoryX on AlgorithmCategory {
  String get label {
    switch (this) {
      case AlgorithmCategory.classical:
        return 'Classical Ciphers';
      case AlgorithmCategory.modernSymmetric:
        return 'Modern Symmetric';
      case AlgorithmCategory.asymmetric:
        return 'Asymmetric / Public Key';
    }
  }

  IconData get icon {
    switch (this) {
      case AlgorithmCategory.classical:
        return Icons.history_edu;
      case AlgorithmCategory.modernSymmetric:
        return Icons.lock_outline;
      case AlgorithmCategory.asymmetric:
        return Icons.vpn_key;
    }
  }
}

/// Configuration describing one cipher/algorithm entry in the app.
class AlgorithmInfo {
  final String id;
  final String name;
  final String description;
  final AlgorithmCategory category;
  final List<String> inputLabels;
  final bool supportsDecrypt;

  const AlgorithmInfo({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.inputLabels,
    this.supportsDecrypt = true,
  });
}

/// The list of all algorithms registered in the app.
const List<AlgorithmInfo> kAlgorithms = [
  AlgorithmInfo(
    id: 'caesar',
    name: 'Caesar Cipher',
    description:
        'A substitution cipher where each letter is shifted by a fixed '
        'number of positions in the alphabet.',
    category: AlgorithmCategory.classical,
    inputLabels: ['Plaintext', 'Shift'],
  ),
  AlgorithmInfo(
    id: 'hill',
    name: 'Hill Cipher',
    description:
        'A polygraphic substitution cipher based on linear algebra. '
        'Letters are encrypted in blocks using a square key matrix.',
    category: AlgorithmCategory.classical,
    inputLabels: ['Plaintext', 'Key Matrix'],
  ),
  AlgorithmInfo(
    id: 'vigenere',
    name: 'Vigenère Cipher',
    description:
        'A polyalphabetic cipher that uses a keyword to apply different '
        'shifts to each letter of the plaintext.',
    category: AlgorithmCategory.classical,
    inputLabels: ['Plaintext', 'Keyword'],
  ),
  AlgorithmInfo(
    id: 'playfair',
    name: 'Playfair Cipher',
    description:
        'A digraph substitution cipher using a 5×5 key square built from '
        'a keyword (I/J merged).',
    category: AlgorithmCategory.classical,
    inputLabels: ['Plaintext', 'Keyword'],
    supportsDecrypt: false,
  ),
  AlgorithmInfo(
    id: 'aes',
    name: 'AES',
    description:
        'Advanced Encryption Standard — a symmetric block cipher with '
        '128-bit blocks, used worldwide for securing data.',
    category: AlgorithmCategory.modernSymmetric,
    inputLabels: ['Plaintext (text)', 'Key (16 bytes)'],
  ),
  AlgorithmInfo(
    id: 'rsa',
    name: 'RSA',
    description:
        'A widely used public-key cryptosystem whose security relies on '
        'the difficulty of factoring large prime products.',
    category: AlgorithmCategory.asymmetric,
    inputLabels: ['Prime p', 'Prime q', 'Message (int)'],
  ),
  AlgorithmInfo(
    id: 'elgamal',
    name: 'ElGamal',
    description:
        'A public-key cipher based on the difficulty of the discrete '
        'logarithm problem over a finite field.',
    category: AlgorithmCategory.asymmetric,
    inputLabels: ['Prime p', 'Generator g', 'Private key x', 'Message m', 'Random k'],
  ),
];
