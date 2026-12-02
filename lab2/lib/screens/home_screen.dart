import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../widgets/challenge_card.dart';
import '../widgets/featured_plan_card.dart';
import '../widgets/filter_chips_bar.dart';
import '../widgets/home_header.dart';
import '../widgets/section_header.dart';
import '../widgets/workout_card.dart';
import 'details_screen.dart';

// Ecranul "21. Home v2" din Figma.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Singura stare locală: ce filtru e selectat (doar evidențiere vizuală).
  String _selectedFilterId = 'all';

  @override
  Widget build(BuildContext context) {
    const feed = homeFeed;

    return Scaffold(
      body: SafeArea(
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
                    onStart: () => ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Ai început planul "${plan.title}"')),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Workout Programs'),
            const SizedBox(height: 12),
            FilterChipsBar(
              filters: feed.filters,
              selectedId: _selectedFilterId,
              onSelected: (id) => setState(() => _selectedFilterId = id),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: feed.workouts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) => WorkoutCard(
                workout: feed.workouts[index],
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const DetailsScreen()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
