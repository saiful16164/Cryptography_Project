# Flutter Cryptography Education Website — Full Prompt

> A HackerRank-themed Flutter Web app for learning cryptographic algorithms interactively.

---

## 🎨 THEME & DESIGN

- Dark background: `#1A1A2E` or `#0D0D0D` (near-black)
- Accent green: `#00EA64` (HackerRank-style bright green)
- Secondary: `#2EC866` for hover states
- Card backgrounds: `#1F2937` or `#111827`
- Font: **JetBrains Mono / Source Code Pro** for inputs/outputs, **Inter or Roboto** for UI text
- Monospace terminal-style text areas for cipher input/output
- Glowing green borders on active cards (box-shadow effect via Flutter decoration)
- HackerRank-style top navbar with logo + algorithm tabs

---

## 📐 LAYOUT

- **Left sidebar:** List of algorithm categories
  - Classical Ciphers (Caesar, Hill, Vigenère, Playfair)
  - Modern Symmetric (AES)
  - Asymmetric / Public Key (RSA, ElGamal)
- **Main content area:**
  - Algorithm title + short educational description
  - Input panel (plaintext / keys)
  - Encrypt / Decrypt toggle buttons
  - Output panel (ciphertext result)
  - "How it works" expandable section with steps

---

## 🔐 ALGORITHMS TO IMPLEMENT

### 1. Caesar Cipher
- **Input:** Plaintext, Shift (int)
- **Output:** Ciphertext
- **Mode:** Encrypt / Decrypt

### 2. Hill Cipher
- **Input:** Plaintext, Key Matrix (2×2 or 3×3, user enters values)
- **Output:** Ciphertext
- **Mode:** Encrypt / Decrypt
- Show matrix multiplication steps visually

### 3. Vigenère Cipher
- **Input:** Plaintext, Keyword
- **Output:** Ciphertext
- **Mode:** Encrypt / Decrypt

### 4. Playfair Cipher
- **Input:** Plaintext, Keyword
- **Output:** Ciphertext
- **Mode:** Encrypt only
- Display the generated 5×5 Playfair key table

### 5. AES (Advanced Encryption Standard)
- **Input:** Plaintext, 128-bit key (hex or text)
- **Output:** Ciphertext (hex)
- **Mode:** Encrypt / Decrypt
- Use the `encrypt` package from pub.dev
- Show number of rounds used

### 6. RSA
- **Input:** Two primes (p, q), message (int)
- **Output:** Public key (e, n), Private key (d, n), Encrypted message, Decrypted message
- Show step-by-step: phi(n), e selection, d calculation

### 7. ElGamal
- **Input:** Prime p, generator g, private key x, message m, random k
- **Output:** Public key y, Ciphertext (c1, c2), Decrypted message
- Show: key generation, encryption, decryption steps

---

## 🧩 FEATURES

1. **Tab/Sidebar navigation** between all 7 algorithms
2. **Encrypt / Decrypt toggle** (green active button, ghost inactive)
3. **Monospace styled TextFields** for input/output (dark background, green border)
4. **Copy to Clipboard** button on output panel
5. **Clear All** button to reset fields
6. **"How It Works"** collapsible section per algorithm (brief educational explanation + formula)
7. **Error messages** for invalid inputs (e.g., non-invertible matrix in Hill, non-prime p in RSA)
8. **Responsive layout** (sidebar collapses to bottom nav on mobile)

---

## 📦 PACKAGES TO USE

```yaml
dependencies:
  flutter:
    sdk: flutter
  encrypt: ^5.0.1           # for AES
  pointycastle: ^3.7.3      # for RSA / asymmetric crypto
  google_fonts: ^6.1.0      # for JetBrains Mono, Inter
  provider: ^6.1.1          # state management
  flutter_highlight: ^0.7.0 # optional: syntax-style output display
```

---

## 🗂️ FOLDER STRUCTURE

```
lib/
├── main.dart
├── theme/
│   └── app_theme.dart          # HackerRank dark theme colors & styles
├── screens/
│   └── home_screen.dart        # Main layout with sidebar
├── widgets/
│   ├── sidebar.dart
│   ├── cipher_panel.dart       # Reusable input/output panel
│   └── how_it_works.dart       # Expandable info box
├── algorithms/
│   ├── caesar.dart
│   ├── hill.dart
│   ├── vigenere.dart
│   ├── playfair.dart
│   ├── aes_cipher.dart
│   ├── rsa.dart
│   └── elgamal.dart
└── models/
    └── algorithm_model.dart    # Name, description, fields config
```

---

## ✅ STYLE DETAILS

- **Buttons:** Rounded corners (`borderRadius: 6`), green fill (`#00EA64`), black text, bold
- **TextFields:** Dark fill (`#0D1117`), green focused border, monospace font
- **Cards:** Subtle border (`#2D2D2D`), slight elevation, padding 20px
- Use `AnimatedContainer` or `AnimatedSwitcher` for smooth algorithm transitions
- Show a small `🔒 Encrypted` or `🔓 Decrypted` status badge on output

---

## 💡 HOW TO USE THIS PROMPT

Paste the full content of this file into a new Claude conversation, then guide it step by step:

1. **Start with layout:**
   > "Build this Flutter web app step by step, starting with the theme and main layout."

2. **Add classical ciphers:**
   > "Now implement Caesar, Vigenère, and Playfair algorithms with their UI panels."

3. **Add Hill Cipher:**
   > "Implement the Hill Cipher with a dynamic matrix input widget and step-by-step output."

4. **Add AES:**
   > "Implement AES encryption/decryption using the `encrypt` package."

5. **Add RSA with steps:**
   > "Implement RSA with step-by-step output showing p, q, n, phi(n), e, and d."

6. **Add ElGamal:**
   > "Implement ElGamal encryption showing key generation, encryption, and decryption steps."

7. **Polish & deploy:**
   > "Make the layout responsive, add copy-to-clipboard, and prepare for Vercel deployment."

---

*Built for educational purposes — helping students understand cryptography visually and interactively.*
