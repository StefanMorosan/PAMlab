import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/sort_option.dart';

// Câmp de căutare + buton "doar favorite" + meniu de sortare.
class SearchSortBar extends StatelessWidget {
  const SearchSortBar({
    super.key,
    required this.onQueryChanged,
    required this.sort,
    required this.onSortSelected,
    required this.onlyFavorites,
    required this.onToggleFavorites,
  });

  final ValueChanged<String> onQueryChanged;
  final SortOption sort;
  final ValueChanged<SortOption> onSortSelected;
  final bool onlyFavorites;
  final VoidCallback onToggleFavorites;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            onChanged: onQueryChanged,
            style: const TextStyle(fontSize: 13),
            decoration: InputDecoration(
              hintText: 'Caută antrenamente',
              hintStyle:
                  const TextStyle(fontSize: 13, color: AppColors.textGrey),
              prefixIcon: const Icon(Icons.search,
                  size: 20, color: AppColors.iconGrey),
              filled: true,
              fillColor: AppColors.surface,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 4),
        IconButton(
          tooltip: 'Doar favorite',
          onPressed: onToggleFavorites,
          icon: Icon(
            onlyFavorites ? Icons.favorite : Icons.favorite_border,
            color: onlyFavorites ? AppColors.notification : AppColors.dark,
          ),
        ),
        PopupMenuButton<SortOption>(
          tooltip: 'Sortează',
          initialValue: sort,
          onSelected: onSortSelected,
          icon: const Icon(Icons.sort, color: AppColors.dark),
          itemBuilder: (context) => [
            for (final option in SortOption.values)
              PopupMenuItem(value: option, child: Text(option.label)),
          ],
        ),
      ],
    );
  }
}
