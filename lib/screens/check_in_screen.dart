import 'package:flutter/material.dart';
import '../models/resident.dart';
import '../models/shelter_enums.dart';
import '../services/shelter_repository.dart';
import '../theme/app_theme.dart';

class CheckInScreen extends StatefulWidget {
  final ShelterRepository repository;
  final VoidCallback onCheckedIn;

  const CheckInScreen({
    super.key,
    required this.repository,
    required this.onCheckedIn,
  });

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emergencyController = TextEditingController();
  final _bedController = TextEditingController();
  final _notesController = TextEditingController();

  AgeGroup _ageGroup = AgeGroup.adult;
  Gender _gender = Gender.female;
  int _partySize = 1;
  late String _selectedZone;
  final Set<SpecialNeed> _selectedNeeds = {};

  @override
  void initState() {
    super.initState();
    final zones = widget.repository.settings.zones;
    _selectedZone = zones.isNotEmpty ? zones.first : 'Zone A';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emergencyController.dispose();
    _bedController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final resident = Resident(
      id: 'res-${DateTime.now().millisecondsSinceEpoch}',
      fullName: _nameController.text.trim(),
      ageGroup: _ageGroup,
      gender: _gender,
      phone: _phoneController.text.trim(),
      emergencyContact: _emergencyController.text.trim(),
      partySize: _partySize,
      zone: _selectedZone,
      bedNumber: _bedController.text.trim().toUpperCase(),
      specialNeeds: _selectedNeeds.toList(),
      notes: _notesController.text.trim(),
      checkInTime: DateTime.now(),
    );

    await widget.repository.checkInResident(resident);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${resident.fullName} checked in to ${resident.zone}'),
        backgroundColor: AppColors.success,
      ),
    );
    widget.onCheckedIn();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Resident Information',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _nameController,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Full Name *',
              prefixIcon: Icon(Icons.person_outline_rounded),
            ),
            validator: (val) =>
                (val == null || val.trim().isEmpty) ? 'Name is required' : null,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<AgeGroup>(
                  value: _ageGroup,
                  decoration: const InputDecoration(labelText: 'Age Group'),
                  items: AgeGroup.values
                      .map((g) => DropdownMenuItem(value: g, child: Text(g.label)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _ageGroup = val);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<Gender>(
                  value: _gender,
                  decoration: const InputDecoration(labelText: 'Gender'),
                  items: Gender.values
                      .map((g) => DropdownMenuItem(value: g, child: Text(g.label)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _gender = val);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Phone Number',
              prefixIcon: Icon(Icons.phone_outlined),
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _emergencyController,
            decoration: const InputDecoration(
              labelText: 'Emergency Contact (Name & Phone)',
              prefixIcon: Icon(Icons.contact_phone_outlined),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Shelter Assignment',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: DropdownButtonFormField<String>(
                  value: _selectedZone,
                  decoration: const InputDecoration(labelText: 'Zone'),
                  items: widget.repository.settings.zones
                      .map((z) => DropdownMenuItem(value: z, child: Text(z)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedZone = val);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: _bedController,
                  decoration: const InputDecoration(
                    labelText: 'Bed / Cot *',
                    hintText: 'A-12',
                  ),
                  validator: (val) => (val == null || val.trim().isEmpty)
                      ? 'Required'
                      : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Party Size (People)',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: _partySize > 1
                            ? () => setState(() => _partySize--)
                            : null,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text(
                        '$_partySize',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _partySize++),
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Medical & Special Needs',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: SpecialNeed.values.map((need) {
              final selected = _selectedNeeds.contains(need);
              return FilterChip(
                label: Text(need.label),
                selected: selected,
                selectedColor: AppColors.accent.withValues(alpha: 0.18),
                onSelected: (val) {
                  setState(() {
                    if (val) {
                      _selectedNeeds.add(need);
                    } else {
                      _selectedNeeds.remove(need);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _notesController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Additional Notes',
              hintText: 'Allergies, dietary needs, or special instructions...',
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.check_circle_outline_rounded),
              label: const Text('Complete Check-In'),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
