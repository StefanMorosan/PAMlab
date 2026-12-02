import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lab4/core/error/failure.dart';
import 'package:lab4/data/datasources/fitness_remote_data_source.dart';
import 'package:lab4/data/repositories/fitness_repository_impl.dart';

// Testăm fluxul data -> domain cu un server fals (fără internet).
void main() {
  final feedJson = {
    'header': {
      'date': 'Friday, 20 May',
      'greeting': 'Good Morning',
      'notification': {'hasUnread': true},
    },
    'todaysChallenge': {
      'title': "Today's Challenge",
      'activity': 'Running',
      'completed': 15,
      'total': 20,
      'progress': 0.75,
    },
    'featuredPlans': <Map<String, dynamic>>[],
    'workoutPrograms': {
      'filters': [
        {'id': 'all', 'name': 'All Type'},
      ],
      'items': [
        {
          'id': 'wp001',
          'title': 'Yoga',
          'calories': 210,
          'durationMinutes': 120,
          'isPro': false,
          'imageUrl': 'https://example.com/a.jpg',
        },
      ],
    },
  };

  test('GET /feed -> entitatea Feed', () async {
    final client = MockClient(
        (request) async => http.Response(jsonEncode(feedJson), 200));
    final repo =
        FitnessRepositoryImpl(FitnessRemoteDataSourceImpl(client: client));

    final feed = await repo.getFeed();

    expect(feed.greeting, 'Good Morning');
    expect(feed.workouts.single.title, 'Yoga');
  });

  test('Eroare 500 -> Failure', () async {
    final client = MockClient((request) async => http.Response('oops', 500));
    final repo =
        FitnessRepositoryImpl(FitnessRemoteDataSourceImpl(client: client));

    await expectLater(repo.getFeed(), throwsA(isA<Failure>()));
  });
}
