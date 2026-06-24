import 'package:flutter/material.dart';
import '../models/algorithm_model.dart';
import '../theme/app_theme.dart';

/// Sidebar with grouped algorithm categories. On narrow screens, the
/// sidebar collapses into a bottom navigation bar.
class Sidebar extends StatelessWidget {
  final String selectedId;
  final ValueChanged<String> onSelect;

  const Sidebar({
    super.key,
    required this.selectedId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final byCategory = <AlgorithmCategory, List<AlgorithmInfo>>{};
    for (final a in kAlgorithms) {
      byCategory.putIfAbsent(a.category, () => []).add(a);
    }

    return Container(
      width: 260,
      color: AppTheme.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                for (final entry in byCategory.entries)
                  _CategoryGroup(
                    category: entry.key,
                    items: entry.value,
                    selectedId: selectedId,
                    onSelect: onSelect,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppTheme.border)),
      ),
      child: Row(
        children: [
          const Icon(Icons.shield, color: AppTheme.accent, size: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CryptoEdu',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 18,
                        letterSpacing: 0.5,
                      ),
                ),
                Text(
                  'interactive cryptography',
                  style: AppTheme.monoStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryGroup extends StatelessWidget {
  final AlgorithmCategory category;
  final List<AlgorithmInfo> items;
  final String selectedId;
  final ValueChanged<String> onSelect;

  const _CategoryGroup({
    required this.category,
    required this.items,
    required this.selectedId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 6),
            child: Row(
              children: [
                Icon(category.icon,
                    color: AppTheme.textSecondary, size: 14),
                const SizedBox(width: 6),
                Text(
                  category.label.toUpperCase(),
                  style: AppTheme.monoStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          for (final item in items)
            _AlgorithmTile(
              item: item,
              selected: item.id == selectedId,
              onTap: () => onSelect(item.id),
            ),
        ],
      ),
    );
  }
}

class _AlgorithmTile extends StatelessWidget {
  final AlgorithmInfo item;
  final bool selected;
  final VoidCallback onTap;

  const _AlgorithmTile({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppTheme.accent.withValues(alpha: 0.12) : null,
          border: Border.all(
            color: selected ? AppTheme.accent : Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.arrow_forward_ios : Icons.circle_outlined,
              color: selected ? AppTheme.accent : AppTheme.textSecondary,
              size: selected ? 12 : 6,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                item.name,
                style: AppTheme.monoStyle(
                  color: selected ? AppTheme.accent : AppTheme.textPrimary,
                  fontWeight:
                      selected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
