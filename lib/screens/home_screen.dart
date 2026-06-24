import 'package:flutter/material.dart';

import '../algorithms/aes_cipher.dart';
import '../algorithms/caesar.dart';
import '../algorithms/elgamal.dart';
import '../algorithms/hill.dart';
import '../algorithms/playfair.dart';
import '../algorithms/rsa.dart';
import '../algorithms/vigenere.dart';
import '../models/algorithm_model.dart';
import '../theme/app_theme.dart';
import '../widgets/cipher_panel.dart';
import '../widgets/how_it_works.dart';
import '../widgets/sidebar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedId = kAlgorithms.first.id;

  AlgorithmInfo get _selected =>
      kAlgorithms.firstWhere((a) => a.id == _selectedId);

  void _select(String id) {
    if (id == _selectedId) return;
    setState(() => _selectedId = id);
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 900;
    return Scaffold(
      appBar: _buildAppBar(),
      body: isWide
          ? Row(
              children: [
                Sidebar(selectedId: _selectedId, onSelect: _select),
                const VerticalDivider(width: 1),
                Expanded(child: _AlgorithmView(info: _selected)),
              ],
            )
          : Column(
              children: [
                Expanded(child: _AlgorithmView(info: _selected)),
                _BottomNav(
                  selectedId: _selectedId,
                  onSelect: _select,
                ),
              ],
            ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Row(
        children: [
          const Icon(Icons.shield, color: AppTheme.accent),
          const SizedBox(width: 10),
          Text('CryptoEdu'.toUpperCase()),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppTheme.accent.withValues(alpha: 0.12),
              border: Border.all(color: AppTheme.accent),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              'LEARN',
              style: AppTheme.monoStyle(
                color: AppTheme.accent,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Bottom navigation shown on narrow screens.
class _BottomNav extends StatelessWidget {
  final String selectedId;
  final ValueChanged<String> onSelect;

  const _BottomNav({required this.selectedId, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(top: BorderSide(color: AppTheme.border)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(
            children: [
              for (final a in kAlgorithms)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(a.name),
                    selected: a.id == selectedId,
                    onSelected: (_) => onSelect(a.id),
                    selectedColor: AppTheme.accent.withValues(alpha: 0.2),
                    backgroundColor: AppTheme.card,
                    labelStyle: AppTheme.monoStyle(
                      color: a.id == selectedId
                          ? AppTheme.accent
                          : AppTheme.textPrimary,
                      fontSize: 12,
                      fontWeight: a.id == selectedId
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                    side: BorderSide(
                      color: a.id == selectedId
                          ? AppTheme.accent
                          : AppTheme.border,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Main content area that shows the algorithm's title, inputs, controls
/// and output.
class _AlgorithmView extends StatelessWidget {
  final AlgorithmInfo info;
  const _AlgorithmView({required this.info});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: Column(
          key: ValueKey(info.id),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Header(info: info),
            const SizedBox(height: 24),
            _buildPanel(info),
            const SizedBox(height: 24),
            _howItWorks(info),
          ],
        ),
      ),
    );
  }

  Widget _buildPanel(AlgorithmInfo info) {
    switch (info.id) {
      case 'caesar':
        return const _CaesarPanel();
      case 'hill':
        return const _HillPanel();
      case 'vigenere':
        return const _VigenerePanel();
      case 'playfair':
        return const _PlayfairPanel();
      case 'aes':
        return const _AesPanel();
      case 'rsa':
        return const _RsaPanel();
      case 'elgamal':
        return const _ElGamalPanel();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _howItWorks(AlgorithmInfo info) {
    final content = _howItWorksContent(info.id);
    return HowItWorks(
      title: 'How It Works',
      description: content.description,
      steps: content.steps,
      formula: content.formula,
    );
  }
}

class _Header extends StatelessWidget {
  final AlgorithmInfo info;
  const _Header({required this.info});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(info.name, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 6),
        Text(
          info.description,
          style: AppTheme.monoStyle(
            color: AppTheme.textSecondary,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

class _HowItWorksContent {
  final String description;
  final List<String> steps;
  final String? formula;
  const _HowItWorksContent(this.description, this.steps, [this.formula]);
}

_HowItWorksContent _howItWorksContent(String id) {
  switch (id) {
    case 'caesar':
      return const _HowItWorksContent(
        'Each letter is shifted by a fixed number of positions in the '
            'alphabet. Wraps around from Z back to A.',
        [
          'Pick a shift k in 0..25.',
          'For each letter L: C = (L + k) mod 26 (encrypt).',
          'For decryption: P = (C − k) mod 26.',
          'Non-letters are preserved.',
        ],
        'C = (P + k) mod 26',
      );
    case 'hill':
      return const _HowItWorksContent(
        'Letters are processed in blocks of n. Each block is multiplied '
            'by an n×n key matrix modulo 26.',
        [
          'Choose an invertible n×n key matrix K.',
          'Pad plaintext to a multiple of n using X.',
          'Encrypt each block: C = K · P (mod 26).',
          'Decrypt: P = K⁻¹ · C (mod 26).',
        ],
        'C = K·P mod 26',
      );
    case 'vigenere':
      return const _HowItWorksContent(
        'A polyalphabetic cipher where the shift at each position is '
            'determined by a repeating keyword.',
        [
          'Repeat the keyword to match the plaintext length.',
          'Encrypt: C = (P + Kᵢ) mod 26.',
          'Decrypt: P = (C − Kᵢ) mod 26.',
          'Skip non-letters when advancing the keyword.',
        ],
        'Cᵢ = (Pᵢ + Kᵢ) mod 26',
      );
    case 'playfair':
      return const _HowItWorksContent(
        'Encrypts letter pairs (digraphs) using a 5×5 table built from '
            'a keyword. I and J share the same cell.',
        [
          'Build the 5×5 key table from the keyword.',
          'Split plaintext into digraphs; insert X between doubles.',
          'Same row → shift right; same column → shift down.',
          'Rectangle → swap the columns of the pair.',
        ],
        'C = Eₖ(P)  over digraphs',
      );
    case 'aes':
      return const _HowItWorksContent(
        'A symmetric block cipher with 128-bit blocks and 128/192/256-bit '
            'keys. This app uses AES-128 in ECB mode (educational only).',
        [
          'Expand the 16-byte key into 11 round keys.',
          'AddRoundKey, then 9 rounds of SubBytes, ShiftRows, MixColumns, AddRoundKey.',
          'Final round skips MixColumns.',
          'Total rounds: 10 (AES-128).',
        ],
        'C = AESₖ(P)  (10 rounds, 128-bit block)',
      );
    case 'rsa':
      return const _HowItWorksContent(
        'Trapdoor function based on the difficulty of factoring n = p·q.',
        [
          'Choose two large primes p and q.',
          'Compute n = p·q and φ(n) = (p−1)(q−1).',
          'Pick e with gcd(e, φ) = 1; compute d = e⁻¹ mod φ.',
          'Encrypt: c = mᵉ mod n. Decrypt: m = cᵈ mod n.',
        ],
        'c = mᵉ mod n,  m = cᵈ mod n',
      );
    case 'elgamal':
      return const _HowItWorksContent(
        'Public-key encryption built on the discrete logarithm problem '
            'over a prime field.',
        [
          'Public params: prime p, generator g.',
          'Private key x, public key y = gˣ mod p.',
          'Encrypt with random k: c1 = gᵏ, c2 = m·yᵏ (mod p).',
          'Decrypt: m = c2 · (c1ˣ)⁻¹ (mod p).',
        ],
        'c₁ = gᵏ mod p,  c₂ = m·yᵏ mod p',
      );
    default:
      return const _HowItWorksContent('', []);
  }
}

// ────────────────────────────────────────────────────────────────────────
// Per-algorithm panels
// ────────────────────────────────────────────────────────────────────────

class _CaesarPanel extends StatefulWidget {
  const _CaesarPanel();

  @override
  State<_CaesarPanel> createState() => _CaesarPanelState();
}

class _CaesarPanelState extends State<_CaesarPanel> {
  final _input = TextEditingController();
  final _shift = TextEditingController(text: '3');
  bool _isEncrypt = true;
  String _output = '';
  String? _error;

  void _run() {
    setState(() => _error = null);
    final shift = int.tryParse(_shift.text.trim());
    if (shift == null) {
      setState(() => _error = 'Shift must be an integer.');
      return;
    }
    setState(() {
      _output = _isEncrypt
          ? Caesar.encrypt(_input.text, shift)
          : Caesar.decrypt(_input.text, shift);
    });
  }

  void _clear() {
    setState(() {
      _input.clear();
      _output = '';
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _PanelScaffold(
      inputFields: [
        MonoTextField(
          controller: _input,
          label: 'Plaintext / Ciphertext',
          hint: 'HELLO',
          maxLines: 3,
        ),
        const SizedBox(height: 12),
        MonoTextField(
          controller: _shift,
          label: 'Shift (integer)',
          hint: '3',
        ),
      ],
      output: _output,
      isEncrypted: _isEncrypt,
      error: _error,
      onClear: _clear,
      child: _ModeRow(
        encrypt: _isEncrypt,
        onChange: (v) => setState(() => _isEncrypt = v),
        onRun: _run,
      ),
    );
  }
}

class _HillPanel extends StatefulWidget {
  const _HillPanel();

  @override
  State<_HillPanel> createState() => _HillPanelState();
}

class _HillPanelState extends State<_HillPanel> {
  final _input = TextEditingController();
  final _matrix = TextEditingController(text: '3 3; 2 5');
  bool _isEncrypt = true;
  String _output = '';
  String? _error;

  void _run() {
    setState(() => _error = null);
    try {
      final key = Hill.parseMatrix(_matrix.text);
      if (_isEncrypt) {
        setState(() => _output = Hill.encrypt(_input.text, key));
      } else {
        final res = Hill.decrypt(_input.text, key);
        if (res == null) {
          setState(() => _error =
              'Key matrix is not invertible mod 26. Choose a different one.');
        } else {
          setState(() => _output = res);
        }
      }
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst('FormatException: ', ''));
    }
  }

  void _clear() {
    setState(() {
      _input.clear();
      _output = '';
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _PanelScaffold(
      inputFields: [
        MonoTextField(
          controller: _input,
          label: 'Plaintext / Ciphertext',
          maxLines: 3,
        ),
        const SizedBox(height: 12),
        MonoTextField(
          controller: _matrix,
          label: 'Key matrix (e.g. "3 3; 2 5" for 2×2)',
          hint: '3 3; 2 5',
        ),
      ],
      output: _output,
      isEncrypted: _isEncrypt,
      error: _error,
      onClear: _clear,
      child: _ModeRow(
        encrypt: _isEncrypt,
        onChange: (v) => setState(() => _isEncrypt = v),
        onRun: _run,
      ),
    );
  }
}

class _VigenerePanel extends StatefulWidget {
  const _VigenerePanel();

  @override
  State<_VigenerePanel> createState() => _VigenerePanelState();
}

class _VigenerePanelState extends State<_VigenerePanel> {
  final _input = TextEditingController();
  final _key = TextEditingController(text: 'KEY');
  bool _isEncrypt = true;
  String _output = '';
  String? _error;

  void _run() {
    setState(() => _error = null);
    try {
      setState(() {
        _output = _isEncrypt
            ? Vigenere.encrypt(_input.text, _key.text)
            : Vigenere.decrypt(_input.text, _key.text);
      });
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst('FormatException: ', ''));
    }
  }

  void _clear() {
    setState(() {
      _input.clear();
      _output = '';
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _PanelScaffold(
      inputFields: [
        MonoTextField(
          controller: _input,
          label: 'Plaintext / Ciphertext',
          maxLines: 3,
        ),
        const SizedBox(height: 12),
        MonoTextField(
          controller: _key,
          label: 'Keyword',
          hint: 'LEMON',
        ),
      ],
      output: _output,
      isEncrypted: _isEncrypt,
      error: _error,
      onClear: _clear,
      child: _ModeRow(
        encrypt: _isEncrypt,
        onChange: (v) => setState(() => _isEncrypt = v),
        onRun: _run,
      ),
    );
  }
}

class _PlayfairPanel extends StatefulWidget {
  const _PlayfairPanel();

  @override
  State<_PlayfairPanel> createState() => _PlayfairPanelState();
}

class _PlayfairPanelState extends State<_PlayfairPanel> {
  final _input = TextEditingController();
  final _key = TextEditingController(text: 'MONARCH');
  bool _isEncrypt = true;
  String _output = '';
  String? _error;
  List<List<String>>? _table;

  void _run() {
    setState(() => _error = null);
    try {
      final table = Playfair.buildTable(_key.text);
      setState(() {
        _table = table;
        _output = _isEncrypt
            ? Playfair.encrypt(_input.text, _key.text)
            : Playfair.decrypt(_input.text, _key.text);
      });
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst('FormatException: ', ''));
    }
  }

  void _clear() {
    setState(() {
      _input.clear();
      _output = '';
      _error = null;
      _table = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _PanelScaffold(
      inputFields: [
        MonoTextField(
          controller: _input,
          label: 'Plaintext / Ciphertext',
          maxLines: 3,
        ),
        const SizedBox(height: 12),
        MonoTextField(
          controller: _key,
          label: 'Keyword',
          hint: 'MONARCH',
        ),
        if (_table != null) ...[
          const SizedBox(height: 16),
          Text(
            'Key table',
            style: AppTheme.monoStyle(
              color: AppTheme.accent,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          _PlayfairTable(table: _table!),
        ],
      ],
      output: _output,
      isEncrypted: _isEncrypt,
      error: _error,
      onClear: _clear,
      child: _ModeRow(
        encrypt: _isEncrypt,
        onChange: (v) => setState(() => _isEncrypt = v),
        onRun: _run,
      ),
    );
  }
}

class _PlayfairTable extends StatelessWidget {
  final List<List<String>> table;
  const _PlayfairTable({required this.table});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.accent),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          for (final row in table)
            Row(
              children: [
                for (final cell in row)
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppTheme.inputFill,
                        border: Border.all(color: AppTheme.border),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        cell,
                        style: AppTheme.monoStyle(
                          color: AppTheme.accent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _AesPanel extends StatefulWidget {
  const _AesPanel();

  @override
  State<_AesPanel> createState() => _AesPanelState();
}

class _AesPanelState extends State<_AesPanel> {
  final _input = TextEditingController(text: 'hello world');
  final _key = TextEditingController(text: 'thisisakey123456');
  bool _isEncrypt = true;
  String _output = '';
  String? _error;

  void _run() {
    setState(() => _error = null);
    try {
      setState(() {
        _output = _isEncrypt
            ? AesCipher.encrypt(_input.text, _key.text)
            : AesCipher.decrypt(_input.text, _key.text);
      });
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst(
            RegExp(r'^(FormatException|Exception):\s*'),
            '',
          ));
    }
  }

  void _clear() {
    setState(() {
      _input.clear();
      _output = '';
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _PanelScaffold(
      inputFields: [
        MonoTextField(
          controller: _input,
          label: 'Plaintext / Base64 ciphertext',
          maxLines: 3,
        ),
        const SizedBox(height: 12),
        MonoTextField(
          controller: _key,
          label: 'AES-128 key (exactly 16 bytes)',
          hint: '16 chars or 32 hex chars',
        ),
        const SizedBox(height: 8),
        Text(
          'Rounds used: ${AesCipher.rounds} (AES-128)',
          style: AppTheme.monoStyle(
            color: AppTheme.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
      output: _output,
      isEncrypted: _isEncrypt,
      error: _error,
      onClear: _clear,
      child: _ModeRow(
        encrypt: _isEncrypt,
        onChange: (v) => setState(() => _isEncrypt = v),
        onRun: _run,
      ),
    );
  }
}

class _RsaPanel extends StatefulWidget {
  const _RsaPanel();

  @override
  State<_RsaPanel> createState() => _RsaPanelState();
}

class _RsaPanelState extends State<_RsaPanel> {
  final _p = TextEditingController(text: '61');
  final _q = TextEditingController(text: '53');
  final _m = TextEditingController(text: '42');
  String _output = '';
  String? _error;
  List<RsaStep> _steps = const [];

  void _run() {
    setState(() => _error = null);
    try {
      final p = BigInt.parse(_p.text.trim());
      final q = BigInt.parse(_q.text.trim());
      final m = BigInt.parse(_m.text.trim());
      final res = Rsa.run(p, q, m);
      final lines = <String>[];
      for (final s in res.steps) {
        lines.add('${s.label}: ${s.value}');
      }
      setState(() {
        _output = 'Encrypted: ${res.encrypted}\n'
            'Decrypted: ${res.decrypted}';
        _steps = res.steps;
      });
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst(
            RegExp(r'^(FormatException|Exception|StateError):\s*'),
            '',
          ));
    }
  }

  void _clear() {
    setState(() {
      _p.text = '61';
      _q.text = '53';
      _m.text = '42';
      _output = '';
      _steps = const [];
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _PanelScaffold(
      inputFields: [
        Row(
          children: [
            Expanded(
              child: MonoTextField(controller: _p, label: 'Prime p'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MonoTextField(controller: _q, label: 'Prime q'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MonoTextField(controller: _m, label: 'Message m (int)'),
            ),
          ],
        ),
      ],
      output: _output,
      isEncrypted: true,
      error: _error,
      onClear: _clear,
      allowDecrypt: false,
      extraOutput: _steps.isEmpty
          ? null
          : Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Key generation steps',
                      style: AppTheme.monoStyle(
                        color: AppTheme.accent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (final s in _steps)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          '${s.label}  =  ${s.value}',
                          style: AppTheme.monoStyle(fontSize: 13),
                        ),
                      ),
                  ],
                ),
              ),
            ),
      child: _ModeRow(
        encrypt: true,
        onChange: (_) {},
        onRun: _run,
        hideToggle: true,
      ),
    );
  }
}

class _ElGamalPanel extends StatefulWidget {
  const _ElGamalPanel();

  @override
  State<_ElGamalPanel> createState() => _ElGamalPanelState();
}

class _ElGamalPanelState extends State<_ElGamalPanel> {
  final _p = TextEditingController(text: '467');
  final _g = TextEditingController(text: '2');
  final _x = TextEditingController(text: '127');
  final _m = TextEditingController(text: '100');
  final _k = TextEditingController(text: '53');
  String _output = '';
  String? _error;
  List<ElGamalStep> _steps = const [];

  void _run() {
    setState(() => _error = null);
    try {
      final p = BigInt.parse(_p.text.trim());
      final g = BigInt.parse(_g.text.trim());
      final x = BigInt.parse(_x.text.trim());
      final m = BigInt.parse(_m.text.trim());
      final k = BigInt.parse(_k.text.trim());
      final res = ElGamal.run(p, g, x, m, k);
      setState(() {
        _output = 'Public key y: ${res.publicKey}\n'
            'Ciphertext (c1, c2): (${res.ciphertextC1}, ${res.ciphertextC2})\n'
            'Decrypted m: ${res.decrypted}';
        _steps = res.steps;
      });
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst(
            RegExp(r'^(FormatException|Exception|StateError):\s*'),
            '',
          ));
    }
  }

  void _clear() {
    setState(() {
      _p.text = '467';
      _g.text = '2';
      _x.text = '127';
      _m.text = '100';
      _k.text = '53';
      _output = '';
      _steps = const [];
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _PanelScaffold(
      inputFields: [
        Row(
          children: [
            Expanded(
              child: MonoTextField(controller: _p, label: 'Prime p'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MonoTextField(controller: _g, label: 'Generator g'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MonoTextField(controller: _x, label: 'Private x'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: MonoTextField(controller: _m, label: 'Message m'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MonoTextField(controller: _k, label: 'Random k'),
            ),
            const SizedBox(width: 12),
            const Expanded(child: SizedBox.shrink()),
          ],
        ),
      ],
      output: _output,
      isEncrypted: true,
      error: _error,
      onClear: _clear,
      allowDecrypt: false,
      extraOutput: _steps.isEmpty
          ? null
          : Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Key generation / encryption / decryption',
                      style: AppTheme.monoStyle(
                        color: AppTheme.accent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (final s in _steps)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          '${s.label}  =  ${s.value}',
                          style: AppTheme.monoStyle(fontSize: 13),
                        ),
                      ),
                  ],
                ),
              ),
            ),
      child: _ModeRow(
        encrypt: true,
        onChange: (_) {},
        onRun: _run,
        hideToggle: true,
      ),
    );
  }
}

// ────────────────────────────────────────────────────────────────────────
// Shared scaffold for the input/output column
// ────────────────────────────────────────────────────────────────────────

class _PanelScaffold extends StatelessWidget {
  final List<Widget> inputFields;
  final String output;
  final bool isEncrypted;
  final VoidCallback onClear;
  final String? error;
  final bool allowDecrypt;
  final Widget? extraOutput;
  final Widget child; // mode toggle + run button row (set by caller)

  const _PanelScaffold({
    required this.inputFields,
    required this.output,
    required this.isEncrypted,
    required this.onClear,
    required this.child,
    this.error,
    this.allowDecrypt = true,
    this.extraOutput,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Input',
                  style: AppTheme.monoStyle(
                    color: AppTheme.accent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ...inputFields,
                const SizedBox(height: 16),
                Row(
                  children: [
                    child,
                    const Spacer(),
                    OutlinedButton.icon(
                      onPressed: onClear,
                      icon: const Icon(Icons.clear_all, size: 18),
                      label: const Text('Clear'),
                    ),
                  ],
                ),
                if (error != null) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.error.withValues(alpha: 0.1),
                      border: Border.all(color: AppTheme.error),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline,
                            color: AppTheme.error, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            error!,
                            style: AppTheme.monoStyle(
                              color: AppTheme.error,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Output',
          style: AppTheme.monoStyle(
            color: AppTheme.accent,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        OutputPanel(content: output, isEncrypted: isEncrypted),
        if (extraOutput != null) ...[
          const SizedBox(height: 20),
          Text(
            'Steps',
            style: AppTheme.monoStyle(
              color: AppTheme.accent,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          extraOutput!,
        ],
      ],
    );
  }
}

/// Helper that builds the mode toggle + Run button row used by every
/// cipher panel.
class _ModeRow extends StatelessWidget {
  final bool encrypt;
  final ValueChanged<bool> onChange;
  final VoidCallback onRun;
  final bool hideToggle;

  const _ModeRow({
    required this.encrypt,
    required this.onChange,
    required this.onRun,
    this.hideToggle = false,
  });

  @override
  Widget build(BuildContext context) {
    if (hideToggle) {
      return ElevatedButton.icon(
        onPressed: onRun,
        icon: const Icon(Icons.play_arrow, size: 18),
        label: const Text('Run'),
      );
    }
    return Row(
      children: [
        ModeToggle(
          isEncrypt: encrypt,
          onChanged: onChange,
        ),
        const SizedBox(width: 12),
        ElevatedButton.icon(
          onPressed: onRun,
          icon: const Icon(Icons.play_arrow, size: 18),
          label: Text(encrypt ? 'Encrypt' : 'Decrypt'),
        ),
      ],
    );
  }
}
