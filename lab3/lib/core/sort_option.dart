enum SortOption { none, nameAsc, caloriesDesc, durationAsc }

extension SortOptionLabel on SortOption {
  String get label {
    switch (this) {
      case SortOption.none:
        return 'Implicit';
      case SortOption.nameAsc:
        return 'Nume (A–Z)';
      case SortOption.caloriesDesc:
        return 'Calorii (cele mai multe)';
      case SortOption.durationAsc:
        return 'Durată (cele mai scurte)';
    }
  }
}
