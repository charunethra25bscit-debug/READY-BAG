import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/emergency_contact.dart';
import '../models/family_plan.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  Future<void> _copyNumber(BuildContext context, EmergencyContact contact) async {
    await Clipboard.setData(ClipboardData(text: contact.phone));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied ${contact.name}: ${contact.phone}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _callNumber(BuildContext context, EmergencyContact contact) async {
    final uri = Uri(scheme: 'tel', path: contact.phone.replaceAll(' ', ''));
    final launched = await launchUrl(uri);
    if (!launched && context.mounted) {
      await _copyNumber(context, contact);
    }
  }

  Future<void> _showAddContactDialog(BuildContext context) async {
    final nameCtrl = TextEditingController();
    final roleCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final notesCtrl = TextEditingController();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Personal Contact'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Full name',
                  hintText: 'e.g. Priya Sharma',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: roleCtrl,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Relationship / role',
                  hintText: 'e.g. Sister, Neighbor, Doctor',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone number',
                  hintText: 'e.g. +91 98765 43210',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: notesCtrl,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  hintText: 'e.g. Has spare house key',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (nameCtrl.text.trim().isEmpty ||
                  phoneCtrl.text.trim().isEmpty) {
                return;
              }
              Navigator.pop(ctx, true);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true && context.mounted) {
      await AppStateScope.of(context).addPersonalContact(
        name: nameCtrl.text,
        role: roleCtrl.text,
        phone: phoneCtrl.text,
        notes: notesCtrl.text,
      );
    }

    nameCtrl.dispose();
    roleCtrl.dispose();
    phoneCtrl.dispose();
    notesCtrl.dispose();
  }

  Future<void> _showFamilyPlanDialog(
    BuildContext context,
    FamilyPlan current,
  ) async {
    final homeCtrl = TextEditingController(text: current.homeMeetingSpot);
    final hoodCtrl = TextEditingController(text: current.neighborhoodSpot);
    final outCtrl = TextEditingController(text: current.outOfTownContact);
    final medCtrl = TextEditingController(text: current.medicalNotes);
    final routeCtrl = TextEditingController(text: current.evacuationRoute);

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Family Emergency Plan'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: homeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Immediate meeting spot',
                  hintText: 'e.g. Front garden gate',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: hoodCtrl,
                decoration: const InputDecoration(
                  labelText: 'Neighborhood safe spot',
                  hintText: 'e.g. Community park / school ground',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: outCtrl,
                decoration: const InputDecoration(
                  labelText: 'Out-of-town check-in contact',
                  hintText: 'e.g. Uncle Raj (+91 ...)',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: routeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Primary evacuation route',
                  hintText: 'e.g. Main Rd -> Hill Bypass',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: medCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Blood groups / allergies / meds',
                  hintText: 'e.g. O+, Penicillin allergy',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save Plan'),
          ),
        ],
      ),
    );

    if (saved == true && context.mounted) {
      await AppStateScope.of(context).updateFamilyPlan(
        FamilyPlan(
          homeMeetingSpot: homeCtrl.text.trim(),
          neighborhoodSpot: hoodCtrl.text.trim(),
          outOfTownContact: outCtrl.text.trim(),
          evacuationRoute: routeCtrl.text.trim(),
          medicalNotes: medCtrl.text.trim(),
        ),
      );
    }

    homeCtrl.dispose();
    hoodCtrl.dispose();
    outCtrl.dispose();
    medCtrl.dispose();
    routeCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);
    final plan = state.familyPlan;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddContactDialog(context),
        icon: const Icon(Icons.person_add_rounded),
        label: const Text('Add Contact'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
        children: [
          // Highlighted 112 India National Emergency Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF991B1B), AppTheme.emergencyRed],
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.emergency_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'India Emergency: 112',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        '24x7 Police, Fire, Ambulance & Disaster Rescue',
                        style: TextStyle(
                          color: Color(0xFFFEE2E2),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: () =>
                      _callNumber(context, state.systemContacts.first),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.emergencyRed,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                  ),
                  icon: const Icon(Icons.call_rounded, size: 18),
                  label: const Text('Call 112'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Family Emergency Plan summary card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.family_restroom_rounded,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Family Emergency Plan',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => _showFamilyPlanDialog(context, plan),
                        icon: const Icon(Icons.edit_rounded, size: 16),
                        label: Text(plan.filledCount == 0 ? 'Set up' : 'Edit'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  _PlanLine(
                    label: 'Home spot',
                    value: plan.homeMeetingSpot,
                  ),
                  _PlanLine(
                    label: 'Neighborhood spot',
                    value: plan.neighborhoodSpot,
                  ),
                  _PlanLine(
                    label: 'Out-of-town contact',
                    value: plan.outOfTownContact,
                  ),
                  _PlanLine(
                    label: 'Evacuation route',
                    value: plan.evacuationRoute,
                  ),
                  _PlanLine(
                    label: 'Medical notes',
                    value: plan.medicalNotes,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Official Emergency Helplines',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var i = 0; i < state.systemContacts.length; i++) ...[
                  _ContactTile(
                    contact: state.systemContacts[i],
                    onCall: () => _callNumber(context, state.systemContacts[i]),
                    onCopy: () => _copyNumber(context, state.systemContacts[i]),
                  ),
                  if (i < state.systemContacts.length - 1)
                    const Divider(height: 1),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Personal Emergency Contacts',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          if (state.personalContacts.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.contacts_outlined,
                      size: 36,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'No personal contacts saved yet',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Add family, neighbors, or your doctor for quick offline access.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (var i = 0; i < state.personalContacts.length; i++) ...[
                    _ContactTile(
                      contact: state.personalContacts[i],
                      onCall: () =>
                          _callNumber(context, state.personalContacts[i]),
                      onCopy: () =>
                          _copyNumber(context, state.personalContacts[i]),
                      onDelete: () => state.deletePersonalContact(
                        state.personalContacts[i].id,
                      ),
                    ),
                    if (i < state.personalContacts.length - 1)
                      const Divider(height: 1),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _PlanLine extends StatelessWidget {
  const _PlanLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEmpty = value.trim().isEmpty;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 132,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(
              isEmpty ? 'Not set yet' : value,
              style: theme.textTheme.bodySmall?.copyWith(
                fontStyle: isEmpty ? FontStyle.italic : FontStyle.normal,
                color: isEmpty
                    ? theme.colorScheme.onSurfaceVariant
                    : theme.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.contact,
    required this.onCall,
    required this.onCopy,
    this.onDelete,
  });

  final EmergencyContact contact;
  final VoidCallback onCall;
  final VoidCallback onCopy;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: contact.isSystem
            ? AppTheme.emergencyRed.withValues(alpha: 0.14)
            : theme.colorScheme.primaryContainer,
        foregroundColor: contact.isSystem
            ? AppTheme.emergencyRed
            : theme.colorScheme.primary,
        child: Icon(
          contact.isSystem ? Icons.emergency_rounded : Icons.person_rounded,
        ),
      ),
      title: Text(
        contact.name,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      subtitle: Text(
        '${contact.role}  •  ${contact.phone}'
        '${contact.notes.isNotEmpty ? '\n${contact.notes}' : ''}',
        style: theme.textTheme.bodySmall,
      ),
      isThreeLine: contact.notes.isNotEmpty,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Quick call ${contact.phone}',
            icon: Icon(
              Icons.call_rounded,
              size: 20,
              color: contact.isSystem
                  ? AppTheme.emergencyRed
                  : theme.colorScheme.primary,
            ),
            onPressed: onCall,
          ),
          IconButton(
            tooltip: 'Copy number',
            icon: const Icon(Icons.copy_rounded, size: 19),
            onPressed: onCopy,
          ),
          if (onDelete != null)
            IconButton(
              tooltip: 'Delete contact',
              icon: const Icon(Icons.delete_outline_rounded, size: 20),
              onPressed: onDelete,
            ),
        ],
      ),
    );
  }
}
