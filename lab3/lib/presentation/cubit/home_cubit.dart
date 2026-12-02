import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/sort_option.dart';
import '../../data/fitness_repository.dart';
import '../../models/fitness_models.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeState());

  final FitnessRepository _repository;

  // Încarcă datele asincron: Loading -> Success / Empty / Error.
  Future<void> load() async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final feed = await _repository.loadFeed();
      emit(_applyFilters(state.copyWith(feed: feed)));
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: 'Nu s-au putut încărca datele.\n$e',
      ));
    }
  }

  void search(String query) => _update(state.copyWith(query: query));

  void selectFilter(String filterId) =>
      _update(state.copyWith(selectedFilterId: filterId));

  void sortBy(SortOption sort) => _update(state.copyWith(sort: sort));

  void toggleOnlyFavorites() =>
      _update(state.copyWith(onlyFavorites: !state.onlyFavorites));

  void toggleFavorite(String workoutId) {
    final favorites = Set<String>.from(state.favoriteIds);
    if (!favorites.remove(workoutId)) favorites.add(workoutId);
    _update(state.copyWith(favoriteIds: favorites));
  }

  void _update(HomeState newState) {
    if (newState.feed == null) return; // datele nu sunt încă încărcate
    emit(_applyFilters(newState));
  }

  // Căutare + filtrare + favorite + sortare, apoi alegem Success sau Empty.
  HomeState _applyFilters(HomeState s) {
    final query = s.query.trim().toLowerCase();

    final List<Workout> result = s.feed!.workouts.where((w) {
      final title = w.title.toLowerCase();
      final matchesQuery = query.isEmpty || title.contains(query);
      final matchesFilter =
          s.selectedFilterId == 'all' || title.contains(s.selectedFilterId);
      final matchesFavorite = !s.onlyFavorites || s.isFavorite(w.id);
      return matchesQuery && matchesFilter && matchesFavorite;
    }).toList();

    switch (s.sort) {
      case SortOption.nameAsc:
        result.sort((a, b) => a.title.compareTo(b.title));
      case SortOption.caloriesDesc:
        result.sort((a, b) => b.calories.compareTo(a.calories));
      case SortOption.durationAsc:
        result.sort((a, b) => a.durationMinutes.compareTo(b.durationMinutes));
      case SortOption.none:
        break;
    }

    return s.copyWith(
      visibleWorkouts: result,
      status: result.isEmpty ? HomeStatus.empty : HomeStatus.success,
    );
  }
}
