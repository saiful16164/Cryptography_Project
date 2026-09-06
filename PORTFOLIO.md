# 🛡️ CryptoEdu — Portfolio Case Study

> **Interactive Cryptography Visualizer & Educational Suite**  
> *A full-stack educational tool bringing cryptographic mathematics to life with high-performance Flutter Web.*

---

## 🔗 Quick Links

- 🌐 **Live Application:** [https://cryptography-project-black.vercel.app/](https://cryptography-project-black.vercel.app/)
- 💻 **Source Code:** [https://github.com/saiful16164/Cryptography_Project](https://github.com/saiful16164/Cryptography_Project)
- 👤 **Developer:** Saiful Islam ([@saiful16164](https://github.com/saiful16164))
- 🏷️ **Role:** Lead Flutter & Cryptography Engineer
- ⏱️ **Timeline:** 2026

---

## 📌 Project Overview & Purpose

Modern cryptographic algorithms are the invisible backbone of Internet security, yet their underlying mathematical concepts (modular arithmetic, Galois fields, linear matrix transformations, prime factorization, and discrete logarithms) are notoriously abstract and intimidating for learners.

**CryptoEdu** was engineered to solve this challenge. It is an interactive, responsive web application inspired by HackerRank’s developer-first aesthetic. It allows students, developers, and educators to interact with classical ciphers and modern public-key cryptosystems in real time, exposing the internal state and mathematical equations at each step.

---

## 🚀 Key Features

- **7 Fully Implemented Cryptosystems:**
  - **Caesar Cipher:** Additive modular shifts over $\mathbb{Z}_{26}$ with case preservation.
  - **Hill Cipher:** Block polygraphic linear algebra with dynamic invertible key matrices ($2 \times 2$), modular determinant checks, and matrix multiplication.
  - **Vigenère Cipher:** Polyalphabetic keyword-driven shifting resistant to simple frequency analysis.
  - **Playfair Cipher:** Dynamic $5 \times 5$ digraph matrix generation (merging `I`/`J`) with real-time grid visualization and geometric substitution rules.
  - **AES-128:** Modern symmetric block cipher with 10 transformation rounds (`SubBytes`, `ShiftRows`, `MixColumns`, `AddRoundKey`).
  - **RSA Cryptosystem:** Asymmetric public-key encryption with prime factor pairs $(p, q)$, Euler’s totient $\phi(n)$, modular multiplicative inverse $d \equiv e^{-1} \pmod{\phi(n)}$, and key generation diagnostics.
  - **ElGamal Cryptosystem:** Discrete logarithm trapdoor over finite cyclic groups $\mathbb{Z}_p^*$ with ephemeral key $k$, public key $y = g^x \pmod p$, ciphertext pairs $(c_1, c_2)$, and modular inverse decryption.

- **Real-Time Step-by-Step Educational Breakdown:**
  - Collapsible **"How It Works"** drawers displaying the exact mathematical formulas and algorithm steps.
  - Interactive displays such as the **Playfair 5×5 Table** and **RSA / ElGamal Calculation Panels**.

- **HackerRank Cyberpunk Aesthetics:**
  - High-contrast obsidian dark palette (`#0D0D0D`, `#1A1A2E`, `#00EA64` Emerald Accent).
  - Terminal monospace input and output consoles powered by `JetBrains Mono`.
  - Responsive layout: Collapsible desktop sidebar that adapts smoothly to horizontal touch chip carousels on mobile screens.

---

## 💡 Technical Challenges & Engineering Decisions

### 1. Matrix Invertibility and Modular Multiplicative Inverses in $\mathbb{Z}_{26}$
- **Challenge:** In standard linear algebra, a matrix is invertible if $\det(M) \neq 0$. In modular arithmetic ($\mathbb{Z}_{26}$), a matrix is only invertible if $\gcd(\det(M), 26) = 1$. Standard numerical libraries cannot handle modular matrix inversion.
- **Solution:** Implemented a custom linear algebra module in pure Dart that computes determinants, validates coprimality with 26, uses the Extended Euclidean algorithm to find the modular inverse of the determinant, and applies adjugate matrix multiplication mod 26.

### 2. Arbitrary-Precision Math for Public-Key Systems
- **Challenge:** Asymmetric cryptosystems like RSA and ElGamal involve modular exponentiation ($c \equiv m^e \pmod n$) that quickly overflows standard 64-bit integers.
- **Solution:** Designed the cryptographic engine using Dart’s native `BigInt` data types and fast modular exponentiation (`modPow`) to ensure 100% computational correctness without precision loss.

### 3. Edge-First Zero-Latency Security
- **Challenge:** Sending plaintext to an external server for encryption creates network latency and privacy risks.
- **Solution:** Compiled 100% of the cryptographic logic client-side to Flutter Web (WebAssembly / CanvasKit). No user data leaves the browser, enabling instant sub-millisecond execution.

### 4. Clean Separation of Mathematical Engines and UI State
- **Architecture:** Isolated all cipher algorithms into standalone Dart classes under `lib/algorithms/` with zero Flutter framework dependencies. This allows the math engines to be unit-tested independently and reused across any Dart platform (CLI, backend, Flutter mobile/desktop).

---

## 🛠️ Technology Stack

| Layer | Technology |
| :--- | :--- |
| **Frontend Framework** | Flutter 3.x (Web, Desktop, Mobile) |
| **Programming Language** | Dart 3.8+ |
| **Typography & Fonts** | JetBrains Mono & Inter via `google_fonts` |
| **Cryptographic Primitives** | Custom Pure Dart Engines + `encrypt` & `pointycastle` |
| **State Management** | `provider` & Reactive Flutter State |
| **Hosting & CI/CD** | Vercel (`vercel.json`) |

---

## 📈 Impact & Results

- **Live Production Deployment:** Deployed globally with sub-second page loads on Vercel.
- **Educational Utility:** Adopted as a visual demonstration tool for understanding classical and modern cryptographic principles without relying on command-line math scripts.
- **Maintainable & Scalable:** Clean architecture enables adding new ciphers (e.g., Diffie-Hellman Key Exchange, ECC, SHA-256) by implementing a single class and registering it in the algorithm model registry.
