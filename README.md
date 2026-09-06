<div align="center">

# 🛡️ CryptoEdu

### **Interactive Cryptography Visualizer & Educational Suite**

An interactive, HackerRank-inspired web application built with **Flutter Web** designed to demystify classical ciphers, modern block ciphers, and asymmetric public-key cryptosystems through real-time mathematical visualizations.

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.8+-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Platform](https://img.shields.io/badge/Platform-Web%20%7C%20Desktop%20%7C%20Mobile-00EA64?style=for-the-badge&logo=googlechrome&logoColor=black)](#)
[![License](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](#)
[![Vercel](https://img.shields.io/badge/Deploy-Live%20on%20Vercel-00EA64?style=for-the-badge&logo=vercel&logoColor=black)](https://cryptography-project-black.vercel.app/)

[**🚀 Launch Live Web App »**](https://cryptography-project-black.vercel.app/) · [**Portfolio Case Study »**](PORTFOLIO.md) · [**Explore Features**](#-core-cryptosystems) · [**Architecture**](#-architecture--project-structure) · [**Quickstart**](#-getting-started)

</div>

---

## 📌 Overview & Portfolio Value

**CryptoEdu** bridges abstract mathematical cryptographic algorithms and intuitive human understanding. Rather than treating encryption as an opaque black box, this application dissects each algorithm into its mathematical foundations—from modular arithmetic in $\mathbb{Z}_{26}$ and linear algebra matrix transformations to discrete logarithms and trapdoor permutations using large prime factorizations.

Designed with a high-contrast **cyberpunk / HackerRank developer aesthetic**, the app provides a reactive workspace where developers, cybersecurity students, and educators can experiment with inputs, keys, and parameters while observing step-by-step mathematical computations in real time.

### 🌟 Why This Project Stands Out (For Recruiters & Tech Leads)

- **Pure Mathematical Foundations in Dart**: Implemented classical ciphers and asymmetric algorithms (Hill matrix inversion mod 26, Playfair table synthesis, RSA keypair generation, and ElGamal discrete log operations) from first principles with zero algorithmic shortcuts.
- **Arbitrary-Precision Arithmetic**: Employs Dart's `BigInt` for discrete logarithm and modular exponentiation steps, avoiding floating-point imprecision and integer overflows.
- **Client-Side Edge Execution**: 100% in-browser client execution compiled to Web via Flutter, providing zero-latency encryption/decryption without sending sensitive plaintext over the wire.
- **Adaptive Cyber-Terminal Design System**: Built from the ground up with custom typography (`JetBrains Mono` + `Inter`), custom glassmorphic cards, responsive breakpoint adaptation (desktop sidebar to mobile touch chips), and glow effects.

---

## 🔐 Core Cryptosystems

The platform implements **7 landmark cryptographic algorithms** across 3 distinct security epochs:

| Category | Algorithm | Core Mathematical Concept | Key Space / Parameters | Mode |
| :--- | :--- | :--- | :--- | :---: |
| **Classical** | **Caesar Cipher** | Modular additive shift over $\mathbb{Z}_{26}$ | $k \in \{0, \dots, 25\}$ | Encrypt / Decrypt |
| **Classical** | **Hill Cipher** | Polygraphic block linear algebra: $C \equiv K \cdot P \pmod{26}$ | Invertible $n \times n$ matrix ($\gcd(\det K, 26) = 1$) | Encrypt / Decrypt |
| **Classical** | **Vigenère Cipher** | Polyalphabetic substitution with repeating keyword | Alphabet length $26^L$ ($L$ = key length) | Encrypt / Decrypt |
| **Classical** | **Playfair Cipher** | Digraph substitution on a $5 \times 5$ polybius matrix (I/J merge) | 25! possible grid arrangements | Encrypt / Decrypt |
| **Modern Symmetric** | **AES-128** | SPN (Substitution-Permutation Network), 10 rounds | 128-bit key (16 bytes), 128-bit block | Encrypt / Decrypt |
| **Asymmetric** | **RSA** | Trapdoor one-way function based on prime factorization | Primes $(p, q)$, modulus $n = p \cdot q$, public $e$, private $d$ | Keygen, Encrypt, Decrypt |
| **Asymmetric** | **ElGamal** | Diffie-Hellman trapdoor based on Discrete Logarithm Problem (DLP) | Prime $p$, generator $g$, private $x$, random ephemeral $k$ | Keygen, Encrypt, Decrypt |

---

## 🧠 Algorithmic Deep Dives

<details>
<summary><b>1. Caesar Cipher (Shift Cipher)</b></summary>
<br>

A monoalphabetic substitution cipher where each character $P_i$ is shifted forward by a fixed integer $k$:

$$\text{Encryption: } C \equiv (P + k) \pmod{26}$$
$$\text{Decryption: } P \equiv (C - k) \pmod{26}$$

- **Implementation Highlights**: Preserves case and non-alphabetic characters (whitespace, punctuation), wraps gracefully around mod 26 boundaries.
</details>

<details>
<summary><b>2. Hill Cipher (Linear Algebra in $\mathbb{Z}_{26}$)</b></summary>
<br>

Encodes blocks of $n$ letters as vectors and transforms them via matrix multiplication modulo 26:

$$\mathbf{C} \equiv \mathbf{K} \cdot \mathbf{P} \pmod{26}$$
$$\mathbf{P} \equiv \mathbf{K}^{-1} \cdot \mathbf{C} \pmod{26}$$

- **Key Invertibility Guarantee**: For decryption to exist, the matrix determinant must satisfy $\gcd(\det(\mathbf{K}), 26) = 1$.
- **Modular Inverse Computation**:
  $$\mathbf{K}^{-1} \equiv \det(\mathbf{K})^{-1} \cdot \operatorname{adj}(\mathbf{K}) \pmod{26}$$
  where $\det(\mathbf{K})^{-1}$ is computed via the Extended Euclidean Algorithm.
- **Feature**: Supports $2 \times 2$ matrices with real-time invertibility validation and plaintext padding with `X`.
</details>

<details>
<summary><b>3. Vigenère Cipher (Polyalphabetic Cipher)</b></summary>
<br>

Combines multiple Caesar shifts according to characters of a repeating keyword:

$$C_i \equiv (P_i + K_{i \bmod L}) \pmod{26}$$

- **Feature**: Eliminates single-letter frequency spikes characteristic of monoalphabetic ciphers while advancing key offsets only on valid alphabetic characters.
</details>

<details>
<summary><b>4. Playfair Cipher (Digraph Substitution)</b></summary>
<br>

Encrypts pairs of letters (digraphs) using a dynamic $5 \times 5$ key matrix generated from a passphrase:

1. **Key Table Generation**: Drops duplicates, merges `I` and `J` into a single cell, and fills remaining cells with the rest of the alphabet.
2. **Plaintext Preparation**: Splits into digraphs; automatically inserts filler character `X` between repeated letters and appends `X` if the text length is odd.
3. **Geometric Transformation Rules**:
   - **Same Row**: Shift each letter one position right (wrap around).
   - **Same Column**: Shift each letter one position down (wrap around).
   - **Rectangle**: Form a bounding box and exchange column indices.
- **UI Feature**: Renders the generated $5 \times 5$ matrix in real-time.
</details>

<details>
<summary><b>5. AES-128 (Advanced Encryption Standard)</b></summary>
<br>

Industry-standard symmetric cipher utilizing a 128-bit key and 10 transformation rounds over Galois Fields $\operatorname{GF}(2^8)$:

- **Round Routine**:
  1. `SubBytes`: Non-linear S-box substitution.
  2. `ShiftRows`: Cyclic byte transposition across state rows.
  3. `MixColumns`: Matrix multiplication over $\operatorname{GF}(2^8)$ (omitted in round 10).
  4. `AddRoundKey`: Bitwise XOR with round subkey generated by Key Expansion.
- **Output**: Base64 / Hex representation with round-count metadata.
</details>

<details>
<summary><b>6. RSA Public-Key Cryptosystem</b></summary>
<br>

Public-key system relying on the intractability of prime factorization:

1. **Key Generation**:
   - Pick distinct primes $p$ and $q$.
   - Compute modulus $n = p \cdot q$ and Euler's totient $\phi(n) = (p - 1)(q - 1)$.
   - Choose public exponent $e$ such that $1 < e < \phi(n)$ and $\gcd(e, \phi(n)) = 1$.
   - Compute private exponent $d \equiv e^{-1} \pmod{\phi(n)}$ via Extended Euclidean Algorithm.
2. **Encryption & Decryption**:
   $$c \equiv m^e \pmod n, \quad m \equiv c^d \pmod n$$
- **UI Feature**: Step-by-step breakdown widget detailing $n$, $\phi(n)$, $e$, $d$, and modular reduction.
</details>

<details>
<summary><b>7. ElGamal Cryptosystem</b></summary>
<br>

Asymmetric cipher built on the Diffie-Hellman Discrete Logarithm Problem:

1. **Setup & Keygen**:
   - Cyclic group $\mathbb{Z}_p^*$ with prime $p$ and generator $g$.
   - Private key $x \in [1, p-2]$.
   - Public key $y \equiv g^x \pmod p$.
2. **Encryption** (with ephemeral random $k$):
   $$c_1 \equiv g^k \pmod p, \quad c_2 \equiv (m \cdot y^k) \pmod p$$
3. **Decryption**:
   $$s \equiv c_1^x \pmod p, \quad m \equiv (c_2 \cdot s^{-1}) \pmod p$$
- **UI Feature**: Displays shared secret recovery and verification stages.
</details>

---

## 🎨 UI/UX & Design Philosophy

The interface is inspired by developer-first platforms like **HackerRank** and **LeetCode**, engineered to feel like a high-performance cryptography terminal:

- **Color Palette**:
  - Background: Obsidian `#0D0D0D` and Deep Indigo `#1A1A2E`
  - Cards & Surfaces: `#1F2937` & `#111827`
  - Neon Accent: HackerRank Emerald `#00EA64` with `#2EC866` hover transitions
  - Borders: Precision Subdued Slate `#2D2D2D`
- **Typography**:
  - Data / I/O: `GoogleFonts.jetBrainsMono` for strict monospace alignment.
  - Interface: `GoogleFonts.inter` for clean visual hierarchy.
- **Interactive UX Elements**:
  - 🔄 **Mode Toggle**: Seamlessly switch between Encrypt and Decrypt.
  - 📋 **One-Click Clipboard**: Instant copying of ciphertexts and keys.
  - 🧹 **State Reset**: Clear working memory and restore defaults in one click.
  - 💡 **Collapsible "How It Works"**: In-depth explanations and formulas for each algorithm.
  - 📱 **Adaptive Layout**: Side-docked category navigation on desktop; horizontal chip carousels on mobile screens.

---

## 🏗️ Architecture & Project Structure

The project follows clean architecture principles, keeping algorithm logic completely decoupled from Flutter UI widgets. This ensures modularity, high testability, and portability.

```
lib/
├── algorithms/                 # Pure Dart cryptographic implementations (zero UI dependencies)
│   ├── aes_cipher.dart         # AES-128 implementation using encrypt & pointycastle
│   ├── caesar.dart             # Caesar shift & modular wrap-around
│   ├── elgamal.dart            # ElGamal keygen, encryption, decryption, BigInt math
│   ├── hill.dart               # Matrix parsing, determinant, mod 26 inverse, block matrix math
│   ├── playfair.dart           # 5x5 key matrix builder, digraph pairing, rule processing
│   ├── rsa.dart                # RSA keygen, Euler totient, modular inverse, BigInt exp
│   └── vigenere.dart           # Polyalphabetic key repetition & shift calculations
│
├── models/
│   └── algorithm_model.dart    # Domain models, metadata, and category enumerations
│
├── screens/
│   └── home_screen.dart        # Main responsive application shell and per-algorithm views
│
├── theme/
│   └── app_theme.dart          # HackerRank dark theme system, color tokens, typography
│
├── widgets/
│   ├── cipher_panel.dart       # Reusable monospace I/O panels and action bars
│   ├── how_it_works.dart       # Expandable mathematical formula & breakdown drawer
│   └── sidebar.dart            # Desktop sidebar with category grouping
│
└── main.dart                   # Application entrypoint & MaterialApp configuration
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`^3.8.1` or later)
- [Dart SDK](https://dart.dev/get-dart) (`^3.8.1` or later)
- Modern web browser (Chrome, Firefox, Edge, Safari)

### Local Development

1. **Clone the repository:**
   ```bash
   git clone https://github.com/saiful16164/Cryptography_Project.git
   cd Cryptography_Project
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run on Flutter Web:**
   ```bash
   flutter run -d chrome
   ```

4. *(Optional)* **Run as Desktop application (Windows/macOS/Linux):**
   ```bash
   flutter run -d windows
   ```

### Building for Production

To create an optimized, minified WebAssembly/CanvasKit production bundle:

```bash
flutter build web --release
```

The compiled static assets will be emitted to `build/web/`.

---

## ☁️ Deployment

The application is deployed and live at:
👉 **[cryptography-project-black.vercel.app](https://cryptography-project-black.vercel.app/)**

The project includes a ready-to-use [`vercel.json`](file:///vercel.json) configuration for instant zero-configuration deployment on **Vercel**:

```json
{
  "framework": null,
  "outputDirectory": "build/web",
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
```

To deploy via the Vercel CLI:
```bash
npm i -g vercel
vercel
```

---

## 🛠️ Tech Stack & Dependencies

- **Framework**: [Flutter](https://flutter.dev/) (Channel stable)
- **Language**: [Dart](https://dart.dev/)
- **Cryptography Libraries**:
  - [`encrypt: ^5.0.3`](https://pub.dev/packages/encrypt) — Symmetric cryptography abstraction layer
  - [`pointycastle: ^3.9.1`](https://pub.dev/packages/pointycastle) — Low-level cryptographic primitives
- **Typography & Styling**:
  - [`google_fonts: ^6.2.1`](https://pub.dev/packages/google_fonts) — JetBrains Mono & Inter typography
- **State Management**:
  - [`provider: ^6.1.2`](https://pub.dev/packages/provider)

---

## 👨‍💻 Author

**Saiful Islam**
- Live Demo: [cryptography-project-black.vercel.app](https://cryptography-project-black.vercel.app/)
- GitHub: [@saiful16164](https://github.com/saiful16164)
- Repository: [Cryptography_Project](https://github.com/saiful16164/Cryptography_Project)
- Email: saiful1616.islam@gmail.com

---

## 📄 License

This project is licensed under the **MIT License** — feel free to use it for educational, academic, and portfolio reference.