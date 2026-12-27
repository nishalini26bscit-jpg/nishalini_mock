import 'package:flutter/material.dart';
import '../models/resident.dart';
import '../services/shelter_repository.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import 'filter_widgets.dart';

class ResidentDetailSheet extends StatefulWidget {
  final Resident resident;
  final ShelterRepository repository;
  final VoidCallback onCheckOut;

  const ResidentDetailSheet({
    super.key,
    required this.resident,
    required this.repository,
    required this.onCheckOut,
  });

  @override
  State<ResidentDetailSheet> createState() => _ResidentDetailSheetState();
}

class _ResidentDetailSheetState extends State<ResidentDetailSheet> {
  late TextEditingController _bedController;
  late TextEditingController _notesController;
  late String _zone;

  @override
  void initState() {
    super.initState();
    _bedController = TextEditingController(text: widget.resident.bedNumber);
    _notesController = TextEditingController(text: widget.resident.notes);
    _zone = widget.resident.zone;
  }

  @override
  void dispose() {
    _bedController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    final updated = widget.resident.copyWith(
      zone: _zone,
      bedNumber: _bedController.text.trim().toUpperCase(),
      notes: _notesController.text.trim(),
    );
    await widget.repository.updateResident(updated);
    if (!mounted) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Resident details updated')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.resident;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    r.fullName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            Text(
              '${r.ageGroup.label} • ${r.gender.label} • Party of ${r.partySize}',
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 6),
            Text(
              'Checked in: ${Formatters.formatDateTime(r.checkInTime)}',
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
            if (r.phone.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text('Phone: ${r.phone}'),
            ],
            if (r.emergencyContact.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text('Emergency Contact: ${r.emergencyContact}'),
            ],
            if (r.specialNeeds.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: r.specialNeeds
                    .map((n) => SpecialNeedChip(need: n))
                    .toList(),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: DropdownButtonFormField<String>(
                    value: widget.repository.settings.zones.contains(_zone)
                        ? _zone
                        : null,
                    decoration: const InputDecoration(labelText: 'Zone'),
                    items: widget.repository.settings.zones
                        .map((z) => DropdownMenuItem(value: z, child: Text(z)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _zone = val);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _bedController,
                    decoration: const InputDecoration(labelText: 'Bed'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Staff Notes'),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      widget.onCheckOut();
                    },
                    icon: const Icon(Icons.logout_rounded),
                    label: const Text('Check Out'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _saveChanges,
                    icon: const Icon(Icons.save_outlined),
                    label: const Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
