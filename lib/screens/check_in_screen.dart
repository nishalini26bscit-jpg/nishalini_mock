import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'dashboard_screen.dart';

class CheckInScreen extends StatefulWidget {
  final CheckInRecord? existingRecord;

  const CheckInScreen({super.key, this.existingRecord});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  final _emergencyContactController = TextEditingController();
  final _shelterNameController = TextEditingController(text: 'Central Relief Shelter');
  final _shelterIdController = TextEditingController(text: 'SHL-104');
  final _capacityController = TextEditingController(text: '100');
  final _bedController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedZone = 'Family Zone A';
  String _occupancyStatus = 'Available (78/100)';
  int _partySize = 1;
  DateTime _checkInDateTime = DateTime.now();
  final Set<String> _selectedNeeds = {};

  bool get _isEditing => widget.existingRecord != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingRecord;
    if (existing != null) {
      _nameController.text = existing.name;
      _bedController.text = existing.bed;
      _partySize = existing.partySize;
      if (_zones.contains(existing.zone)) {
        _selectedZone = existing.zone;
      }
      if (existing.status == 'Medical') {
        _selectedNeeds.add('Medical Attention');
      }
    }
  }

  static const List<String> _zones = [
    'Family Zone A',
    'General Hall A',
    'General Hall B',
    'Medical Bay',
  ];

  static const List<String> _occupancyStatuses = [
    'Available (78/100)',
    'Near Capacity',
    'Full',
  ];

  static const List<String> _specialNeeds = [
    'Medical Attention',
    'Mobility Aid',
    'Medication',
    'Infant / Child Care',
    'Dietary',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _emergencyContactController.dispose();
    _shelterNameController.dispose();
    _shelterIdController.dispose();
    _capacityController.dispose();
    _bedController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _checkInDateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_checkInDateTime),
    );
    if (pickedTime == null || !mounted) return;

    setState(() {
      _checkInDateTime = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );
    });
  }

  String _formatDateTime(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$y-$m-$d  $h:$min';
  }

  void _submitCheckIn() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final record = CheckInRecord(
      name: _nameController.text.trim(),
      zone: _selectedZone,
      bed: _bedController.text.trim().toUpperCase(),
      partySize: _partySize,
      timeAgo: 'Just now',
      status: _selectedNeeds.contains('Medical Attention')
          ? 'Medical'
          : 'Checked In',
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Checked in ${record.name} to ${record.zone} (Bed ${record.bed})',
        ),
        backgroundColor: AppTheme.safeTeal,
      ),
    );
    Navigator.of(context).pop(record);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Check-In Record' : 'Emergency Check-In'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _SectionHeader(
                  icon: Icons.person_outline_rounded,
                  title: 'Personal Information',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Full name is required'
                      : null,
                  decoration: InputDecoration(
                    labelText: 'Full Name *',
                    hintText: 'e.g. Maria Gonzalez',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: _ageController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        validator: (v) {
                          final age = int.tryParse(v?.trim() ?? '');
                          if (age == null || age < 0 || age > 120) {
                            return 'Valid age';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          labelText: 'Age *',
                          hintText: '34',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 3,
                      child: TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.next,
                        validator: (v) => (v == null || v.trim().length < 7)
                            ? 'Enter valid phone'
                            : null,
                        decoration: InputDecoration(
                          labelText: 'Contact Number *',
                          hintText: '555-0148',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _locationController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Location is required'
                      : null,
                  decoration: InputDecoration(
                    labelText: 'Location / Origin *',
                    hintText: 'e.g. Oakridge District',
                    prefixIcon: const Icon(Icons.location_on_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                InkWell(
                  onTap: _pickDateTime,
                  borderRadius: BorderRadius.circular(12),
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Check-In Date & Time',
                      prefixIcon: const Icon(Icons.event_available_outlined),
                      suffixIcon: const Icon(Icons.edit_calendar_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      _formatDateTime(_checkInDateTime),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _emergencyContactController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: 'Emergency Contact (Name & Phone)',
                    hintText: 'Optional',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const _SectionHeader(
                  icon: Icons.home_work_outlined,
                  title: 'Shelter Assignment',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _shelterNameController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Shelter name is required'
                      : null,
                  decoration: InputDecoration(
                    labelText: 'Shelter Name *',
                    prefixIcon: const Icon(Icons.apartment_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _shelterIdController,
                        textCapitalization: TextCapitalization.characters,
                        textInputAction: TextInputAction.next,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Shelter ID required'
                            : null,
                        decoration: InputDecoration(
                          labelText: 'Shelter ID *',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _capacityController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        validator: (v) {
                          final cap = int.tryParse(v?.trim() ?? '');
                          if (cap == null || cap <= 0) {
                            return 'Valid capacity';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          labelText: 'Capacity *',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _occupancyStatus,
                  decoration: InputDecoration(
                    labelText: 'Occupancy Status *',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: _occupancyStatuses
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(status),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _occupancyStatus = value);
                    }
                  },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _selectedZone,
                  decoration: InputDecoration(
                    labelText: 'Shelter Zone *',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: _zones
                      .map(
                        (zone) => DropdownMenuItem(
                          value: zone,
                          child: Text(zone),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedZone = value);
                    }
                  },
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _bedController,
                        textCapitalization: TextCapitalization.characters,
                        textInputAction: TextInputAction.next,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Bed ID required'
                            : null,
                        decoration: InputDecoration(
                          labelText: 'Bed / Cot ID *',
                          hintText: 'e.g. A-12',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: 'Party Size',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: _partySize > 1
                                  ? () => setState(() => _partySize--)
                                  : null,
                            ),
                            Text(
                              '$_partySize',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: _partySize < 15
                                  ? () => setState(() => _partySize++)
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Text(
                  'Medical & Special Needs',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: _specialNeeds.map((need) {
                    final selected = _selectedNeeds.contains(need);
                    return FilterChip(
                      label: Text(need),
                      selected: selected,
                      selectedColor: AppTheme.emergencyAmber.withValues(
                        alpha: 0.25,
                      ),
                      onSelected: (isSelected) {
                        setState(() {
                          if (isSelected) {
                            _selectedNeeds.add(need);
                          } else {
                            _selectedNeeds.remove(need);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Additional Notes',
                    hintText: 'Allergies, pets, mobility or intake notes...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _submitCheckIn,
                  icon: const Icon(Icons.check_circle_outline_rounded),
                  label: Text(_isEditing ? 'Update Record' : 'Complete Check-In'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionHeader({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryNavy, size: 22),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}
