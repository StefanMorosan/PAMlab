import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/challenge_card.dart';
import '../widgets/featured_plan_card.dart';
import '../widgets/filter_chips_bar.dart';
import '../widgets/home_header.dart';
import '../widgets/search_sort_bar.dart';
import '../widgets/section_header.dart';
import '../widgets/state_views.dart';
import '../widgets/workout_card.dart';
import 'details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            final cubit = context.read<HomeCubit>();

            if (state.status == HomeStatus.error) {
              return ErrorView(
                message: state.errorMessage ?? 'Eroare necunoscută',
                onRetry: cubit.load,
              );
            }
            final feed = state.feed;
            if (feed == null) return const LoadingView();

            return RefreshIndicator(
              onRefresh: cubit.load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                children: [
                  HomeHeader(
                    date: feed.date,
                    greeting: feed.greeting,
                    hasUnread: feed.hasUnreadNotifications,
                  ),
                  const SizedBox(height: 20),
                  ChallengeCard(challenge: feed.challenge),
                  const SizedBox(height: 24),
                  const SectionHeader(title: 'Featured Plan'),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 150,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: feed.featuredPlans.length,
                      separatorBuilder: (context, index) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final plan = feed.featuredPlans[index];
                        return FeaturedPlanCard(
                          plan: plan,
                          onStart: () => _showMessage(
                              context, 'Ai început planul "${plan.title}"'),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  const SectionHeader(title: 'Workout Programs'),
                  const SizedBox(height: 12),
                  SearchSortBar(
                    onQueryChanged: cubit.search,
                    sort: state.sort,
                    onSortSelected: cubit.sortBy,
                    onlyFavorites: state.onlyFavorites,
                    onToggleFavorites: cubit.toggleOnlyFavorites,
                  ),
                  const SizedBox(height: 12),
                  FilterChipsBar(
                    filters: feed.filters,
                    selectedId: state.selectedFilterId,
                    onSelected: cubit.selectFilter,
                  ),
                  const SizedBox(height: 16),
                  if (state.status == HomeStatus.empty)
                    const EmptyView(
                      message: 'Niciun antrenament nu corespunde căutării.',
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.visibleWorkouts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.85,
                      ),
                      itemBuilder: (context, index) {
                        final workout = state.visibleWorkouts[index];
                        return WorkoutCard(
                          workout: workout,
                          isFavorite: state.isFavorite(workout.id),
                          onFavoriteTap: () => cubit.toggleFavorite(workout.id),
                          onTap: () =>
                              Navigator.of(context).push(DetailsScreen.route()),
                        );
                      },
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showMessage(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }
}
