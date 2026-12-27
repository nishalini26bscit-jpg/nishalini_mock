import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class CheckOutScreen extends StatefulWidget {
  final String? initialName;
  final String? initialBed;
  final String? initialZone;

  const CheckOutScreen({
    super.key,
    this.initialName,
    this.initialBed,
    this.initialZone,
  });

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _bedController;
  final _destinationController = TextEditingController();
  final _verifiedByController = TextEditingController();
  final _notesController = TextEditingController();

  String _departureReason = 'Returned Home';
  DateTime _departureDateTime = DateTime.now();

  static const List<String> _reasons = [
    'Returned Home',
    'Transferred to Another Shelter',
    'Medical Transfer',
    'Relocated with Family',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName ?? '');
    _bedController = TextEditingController(text: widget.initialBed ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bedController.dispose();
    _destinationController.dispose();
    _verifiedByController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _departureDateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_departureDateTime),
    );
    if (pickedTime == null || !mounted) return;

    setState(() {
      _departureDateTime = DateTime(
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

  void _submitCheckOut() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Checked out ${_nameController.text.trim()} ($_departureReason)',
        ),
        backgroundColor: AppTheme.primaryNavy,
      ),
    );
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Occupant Check-Out'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryNavy.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppTheme.primaryNavy.withValues(alpha: 0.12),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.logout_rounded,
                        color: AppTheme.primaryNavy,
                        size: 26,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Record departure details and release assigned bed.',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Occupant name is required'
                      : null,
                  decoration: InputDecoration(
                    labelText: 'Occupant Name *',
                    hintText: 'e.g. Maria Gonzalez',
                    prefixIcon: const Icon(Icons.person_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _bedController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Bed / Cot ID is required'
                      : null,
                  decoration: InputDecoration(
                    labelText: 'Bed / Cot ID *',
                    hintText: 'e.g. A-12',
                    prefixIcon: const Icon(Icons.bed_outlined),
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
                      labelText: 'Departure Date & Time',
                      prefixIcon: const Icon(Icons.event_available_outlined),
                      suffixIcon: const Icon(Icons.edit_calendar_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      _formatDateTime(_departureDateTime),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _departureReason,
                  decoration: InputDecoration(
                    labelText: 'Departure Reason *',
                    prefixIcon: const Icon(Icons.info_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: _reasons
                      .map(
                        (reason) => DropdownMenuItem(
                          value: reason,
                          child: Text(reason),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _departureReason = value);
                    }
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _destinationController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: 'Destination / Forwarding Address',
                    hintText: 'Optional',
                    prefixIcon: const Icon(Icons.location_on_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _verifiedByController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Staff name is required'
                      : null,
                  decoration: InputDecoration(
                    labelText: 'Verified By (Staff Name) *',
                    hintText: 'e.g. Alex Morgan',
                    prefixIcon: const Icon(Icons.verified_user_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Departure Notes',
                    hintText: 'Supplies issued, transportation, follow-up...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _submitCheckOut,
                  icon: const Icon(Icons.check_circle_outline_rounded),
                  label: const Text('Confirm Check-Out'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
