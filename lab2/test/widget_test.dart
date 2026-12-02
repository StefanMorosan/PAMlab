import 'package:flutter_test/flutter_test.dart';
import 'package:lab2/data/mock_data.dart';

void main() {
  test('Datele statice corespund designului', () {
    expect(homeFeed.greeting, 'Good Morning');
    expect(homeFeed.featuredPlans.length, 2);
    expect(homeFeed.workouts.length, 3);
    expect(gymDetails.name, 'Mid City Gym Training');
  });
}
