import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Search bar + dropdown filter yang reusable untuk halaman Jadwal/KRS/Nilai
class SearchFilterBar extends StatelessWidget {
  final String hintText;
  final ValueChanged<String> onSearchChanged;
  final String? filterValue;
  final List<String>? filterOptions;
  final String filterLabel;
  final ValueChanged<String?>? onFilterChanged;

  const SearchFilterBar({
    super.key,
    required this.hintText,
    required this.onSearchChanged,
    this.filterValue,
    this.filterOptions,
    this.filterLabel = 'Filter',
    this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          onChanged: onSearchChanged,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: const Icon(Icons.search, color: AppColors.primary),
          ),
        ),
        if (filterOptions != null && onFilterChanged != null) ...[
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: DropdownButtonFormField<String>(
              initialValue: filterValue,
              decoration: InputDecoration(labelText: filterLabel),
              items: [
                const DropdownMenuItem(value: null, child: Text('Semua')),
                ...filterOptions!.map((f) => DropdownMenuItem(value: f, child: Text(f))),
              ],
              onChanged: onFilterChanged,
            ),
          ),
        ],
      ],
    );
  }
}
