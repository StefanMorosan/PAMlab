import '../../core/sort_option.dart';
import '../../domain/entities/fitness.dart';

enum HomeStatus { loading, success, empty, error }

class HomeState {
  const HomeState({
    this.status = HomeStatus.loading,
    this.feed,
    this.visibleWorkouts = const [],
    this.selectedFilterId = 'all',
    this.query = '',
    this.sort = SortOption.none,
    this.favoriteIds = const {},
    this.onlyFavorites = false,
    this.errorMessage,
  });

  final HomeStatus status;
  final Feed? feed; // toate datele primite
  final List<Workout> visibleWorkouts; // lista după căutare/filtrare/sortare
  final String selectedFilterId;
  final String query;
  final SortOption sort;
  final Set<String> favoriteIds;
  final bool onlyFavorites;
  final String? errorMessage;

  bool isFavorite(String workoutId) => favoriteIds.contains(workoutId);

  HomeState copyWith({
    HomeStatus? status,
    Feed? feed,
    List<Workout>? visibleWorkouts,
    String? selectedFilterId,
    String? query,
    SortOption? sort,
    Set<String>? favoriteIds,
    bool? onlyFavorites,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      feed: feed ?? this.feed,
      visibleWorkouts: visibleWorkouts ?? this.visibleWorkouts,
      selectedFilterId: selectedFilterId ?? this.selectedFilterId,
      query: query ?? this.query,
      sort: sort ?? this.sort,
      favoriteIds: favoriteIds ?? this.favoriteIds,
      onlyFavorites: onlyFavorites ?? this.onlyFavorites,
      errorMessage: errorMessage,
    );
  }
}
