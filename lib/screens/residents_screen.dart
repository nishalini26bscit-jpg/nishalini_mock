import 'package:flutter/material.dart';
import '../models/resident.dart';
import '../models/shelter_enums.dart';
import '../services/shelter_repository.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/filter_widgets.dart';
import '../widgets/resident_list_tile.dart';

class ResidentsScreen extends StatefulWidget {
  final ShelterRepository repository;
  final ValueChanged<Resident> onSelectResident;
  final ValueChanged<Resident> onCheckOutResident;

  const ResidentsScreen({
    super.key,
    required this.repository,
    required this.onSelectResident,
    required this.onCheckOutResident,
  });

  @override
  State<ResidentsScreen> createState() => _ResidentsScreenState();
}

class _ResidentsScreenState extends State<ResidentsScreen> {
  final _searchController = TextEditingController();
  String _selectedFilter = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Resident> _filteredResidents() {
    final query = _searchController.text.trim().toLowerCase();
    return widget.repository.activeResidents.where((r) {
      final matchesQuery = query.isEmpty ||
          r.fullName.toLowerCase().contains(query) ||
          r.bedNumber.toLowerCase().contains(query) ||
          r.zone.toLowerCase().contains(query);
      if (!matchesQuery) return false;

      switch (_selectedFilter) {
        case 'Special Needs':
          return r.hasSpecialNeeds;
        case 'Seniors':
          return r.ageGroup == AgeGroup.senior;
        case 'Children':
          return r.ageGroup == AgeGroup.child || r.ageGroup == AgeGroup.youth;
        default:
          return true;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final residents = _filteredResidents();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search by name, bed, or zone...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                    )
                  : null,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: FilterChipBar(
            options: const ['All', 'Special Needs', 'Seniors', 'Children'],
            selected: _selectedFilter,
            onSelected: (val) => setState(() => _selectedFilter = val),
          ),
        ),
        const SizedBox(height: 6),
        Expanded(
          child: residents.isEmpty
              ? const EmptyStateView(
                  icon: Icons.people_outline_rounded,
                  title: 'No Active Residents',
                  subtitle:
                      'Checked-in residents will appear here. Try adjusting your search or filters.',
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: residents.length,
                  itemBuilder: (context, index) {
                    final resident = residents[index];
                    return ResidentListTile(
                      resident: resident,
                      onTap: () => widget.onSelectResident(resident),
                      onCheckOut: () => widget.onCheckOutResident(resident),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
