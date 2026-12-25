import 'package:material_ui/material_ui.dart';
import '../data/default_kit_data.dart';
import '../models/kit_item.dart';
import '../state/app_state.dart';
import 'emergency_bag_guide_screen.dart';

class KitScreen extends StatefulWidget {
  const KitScreen({super.key});

  @override
  State<KitScreen> createState() => _KitScreenState();
}

enum _KitFilter { all, pending, packed }

class _KitScreenState extends State<KitScreen> {
  _KitFilter _filter = _KitFilter.all;

  Future<void> _showAddItemDialog(BuildContext context) async {
    final nameController = TextEditingController();
    final qtyController = TextEditingController(text: '1x');
    var selectedCategory = kKitCategories.first;

    final added = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          title: const Text('Add Custom Supply'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Item name',
                  hintText: 'e.g. Baby formula, spare glasses',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                decoration: const InputDecoration(labelText: 'Category'),
                items: kKitCategories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    setModalState(() => selectedCategory = val);
                  }
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: qtyController,
                decoration: const InputDecoration(
                  labelText: 'Quantity / duration',
                  hintText: 'e.g. 2 bottles, 3 days',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty) return;
                Navigator.pop(context, true);
              },
              child: const Text('Add Item'),
            ),
          ],
        ),
      ),
    );

    if (added == true && context.mounted) {
      await AppStateScope.of(context).addCustomKitItem(
        name: nameController.text,
        category: selectedCategory,
        quantityHint: qtyController.text,
      );
    }
    nameController.dispose();
    qtyController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);
    final items = state.kitItems.where((item) {
      return switch (_filter) {
        _KitFilter.all => true,
        _KitFilter.pending => !item.isChecked,
        _KitFilter.packed => item.isChecked,
      };
    }).toList();

    final grouped = <String, List<KitItem>>{};
    for (final item in items) {
      grouped.putIfAbsent(item.category, () => []).add(item);
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddItemDialog(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Item'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Emergency Ready Bag',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    const EmergencyBagGuideScreen(),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          icon: const Icon(Icons.menu_book_rounded, size: 16),
                          label: const Text('Guide'),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${state.packedKitCount}/${state.kitItems.length} packed',
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: state.kitProgress,
                        minHeight: 8,
                        backgroundColor: theme.colorScheme.outlineVariant
                            .withValues(alpha: 0.35),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          Icons.cloud_done_outlined,
                          size: 15,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Progress auto-saves offline on this device',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                        FilledButton.tonalIcon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Progress saved: ${state.packedKitCount}/${state.kitItems.length} items packed.',
                                ),
                              ),
                            );
                          },
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          icon: const Icon(Icons.save_rounded, size: 15),
                          label: const Text(
                            'Save Progress',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: 8,
                            children: [
                              ChoiceChip(
                                label: const Text('All'),
                                selected: _filter == _KitFilter.all,
                                onSelected: (_) =>
                                    setState(() => _filter = _KitFilter.all),
                              ),
                              ChoiceChip(
                                label: const Text('Pending'),
                                selected: _filter == _KitFilter.pending,
                                onSelected: (_) => setState(
                                  () => _filter = _KitFilter.pending,
                                ),
                              ),
                              ChoiceChip(
                                label: const Text('Packed'),
                                selected: _filter == _KitFilter.packed,
                                onSelected: (_) =>
                                    setState(() => _filter = _KitFilter.packed),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Reset default checklist',
                          icon: const Icon(Icons.refresh_rounded),
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Reset Ready Bag?'),
                                content: const Text(
                                  'This restores the default supply list and unchecks all items.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx, false),
                                    child: const Text('Cancel'),
                                  ),
                                  FilledButton(
                                    onPressed: () => Navigator.pop(ctx, true),
                                    child: const Text('Reset'),
                                  ),
                                ],
                              ),
                            );
                            if (confirm == true && context.mounted) {
                              await state.resetKitChecklist();
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: grouped.isEmpty
                ? Center(
                    child: Text(
                      _filter == _KitFilter.packed
                          ? 'No items packed yet. Start checking off supplies!'
                          : 'Everything is packed. You are ready!',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                    children: [
                      for (final entry in grouped.entries) ...[
                        Padding(
                          padding: const EdgeInsets.only(top: 10, bottom: 8),
                          child: Text(
                            entry.key,
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                        Card(
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            children: [
                              for (var i = 0; i < entry.value.length; i++) ...[
                                _KitItemRow(
                                  item: entry.value[i],
                                  onToggle: () =>
                                      state.toggleKitItem(entry.value[i].id),
                                  onDelete: entry.value[i].isCustom
                                      ? () => state.removeKitItem(
                                          entry.value[i].id,
                                        )
                                      : null,
                                ),
                                if (i < entry.value.length - 1)
                                  const Divider(height: 1),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _KitItemRow extends StatelessWidget {
  const _KitItemRow({
    required this.item,
    required this.onToggle,
    this.onDelete,
  });

  final KitItem item;
  final VoidCallback onToggle;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CheckboxListTile(
      value: item.isChecked,
      controlAffinity: ListTileControlAffinity.leading,
      onChanged: (_) => onToggle(),
      title: Text(
        item.name,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w500,
          decoration: item.isChecked ? TextDecoration.lineThrough : null,
          color: item.isChecked
              ? theme.colorScheme.onSurfaceVariant
              : theme.colorScheme.onSurface,
        ),
      ),
      subtitle: Row(
        children: [
          Text(item.quantityHint, style: theme.textTheme.bodySmall),
          if (item.isEssential) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'Essential',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
            ),
          ],
        ],
      ),
      secondary: onDelete != null
          ? IconButton(
              icon: const Icon(Icons.delete_outline_rounded, size: 20),
              tooltip: 'Remove item',
              onPressed: onDelete,
            )
          : null,
    );
  }
}
