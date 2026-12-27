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

  AgeGroup _ageGroup = AgeGroup.adult;
  Gender _gender = Gender.female;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emergencyController.dispose();
    super.dispose();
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
        ],
      ),
    );
  }
}
