import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lab3/models/fitness_models.dart';

void main() {
  test('JSON-ul se transformă corect în modele', () {
    final json = jsonDecode(File('assets/data/fitness.json').readAsStringSync())
        as Map<String, dynamic>;

    final feed =
        Feed.fromJson(json['fitnessHomePage'] as Map<String, dynamic>);
    final gym = GymDetails.fromJson(
        json['fitnessGymDetailsPage'] as Map<String, dynamic>);

    expect(feed.greeting, 'Good Morning');
    expect(feed.workouts.length, 3);
    expect(feed.featuredPlans.first.title, 'Massive Upper Body');
    expect(gym.name, 'Mid City Gym Training');
    expect(gym.amenities.length, 2);
  });
}
