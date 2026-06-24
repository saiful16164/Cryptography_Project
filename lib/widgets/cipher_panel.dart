import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

/// A monospace text area used for cipher inputs and outputs.
class MonoTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final int minLines;
  final int maxLines;
  final bool readOnly;
  final ValueChanged<String>? onChanged;

  const MonoTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.minLines = 1,
    this.maxLines = 4,
    this.readOnly = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      onChanged: onChanged,
      minLines: minLines,
      maxLines: maxLines,
      style: AppTheme.monoStyle(fontSize: 14),
      cursorColor: AppTheme.accent,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
      ),
    );
  }
}

/// Pill-style toggle between Encrypt and Decrypt modes.
class ModeToggle extends StatelessWidget {
  final bool isEncrypt;
  final ValueChanged<bool> onChanged;
  final bool allowDecrypt;

  const ModeToggle({
    super.key,
    required this.isEncrypt,
    required this.onChanged,
    this.allowDecrypt = true,
  });

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      _segment(
        label: 'Encrypt',
        selected: isEncrypt,
        onTap: () => onChanged(true),
      ),
      if (allowDecrypt)
        _segment(
          label: 'Decrypt',
          selected: !isEncrypt,
          onTap: () => onChanged(false),
        ),
    ];
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppTheme.inputFill,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }

  Widget _segment({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppTheme.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          label,
          style: AppTheme.monoStyle(
            color: selected ? Colors.black : AppTheme.textSecondary,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

/// Output card with copy-to-clipboard and status badge.
class OutputPanel extends StatefulWidget {
  final String content;
  final bool isEncrypted;

  const OutputPanel({
    super.key,
    required this.content,
    required this.isEncrypted,
  });

  @override
  State<OutputPanel> createState() => _OutputPanelState();
}

class _OutputPanelState extends State<OutputPanel> {
  bool _copied = false;

  Future<void> _copy() async {
    if (widget.content.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: widget.content));
    if (!mounted) return;
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _statusBadge(),
                const Spacer(),
                IconButton(
                  tooltip: 'Copy to clipboard',
                  onPressed: widget.content.isEmpty ? null : _copy,
                  icon: Icon(
                    _copied ? Icons.check : Icons.content_copy,
                    color: _copied ? AppTheme.accent : AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SelectableText(
              widget.content.isEmpty ? '—' : widget.content,
              style: AppTheme.monoStyle(
                color: widget.content.isEmpty
                    ? AppTheme.textSecondary
                    : AppTheme.textPrimary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge() {
    final label = widget.isEncrypted ? '🔒 Encrypted' : '🔓 Decrypted';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.accent.withValues(alpha: 0.12),
        border: Border.all(color: AppTheme.accent),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: AppTheme.monoStyle(
          color: AppTheme.accent,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
