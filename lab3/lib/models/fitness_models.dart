// Modelele de date ale aplicației + deserializarea din JSON.

class DailyChallenge {
  const DailyChallenge({
    required this.title,
    required this.activity,
    required this.completed,
    required this.total,
    required this.progress,
  });

  final String title;
  final String activity;
  final int completed;
  final int total;
  final double progress; // 0.0 - 1.0

  factory DailyChallenge.fromJson(Map<String, dynamic> json) => DailyChallenge(
        title: json['title'] as String,
        activity: json['activity'] as String,
        completed: json['completed'] as int,
        total: json['total'] as int,
        progress: (json['progress'] as num).toDouble(),
      );
}

class FeaturedPlan {
  const FeaturedPlan({
    required this.id,
    required this.title,
    required this.duration,
    required this.frequency,
    required this.actionLabel,
    required this.imageUrl,
  });

  final String id;
  final String title;
  final String duration;
  final String frequency;
  final String actionLabel;
  final String imageUrl;

  factory FeaturedPlan.fromJson(Map<String, dynamic> json) => FeaturedPlan(
        id: json['id'] as String,
        title: json['title'] as String,
        duration: json['duration'] as String,
        frequency: json['frequency'] as String,
        actionLabel: json['actionLabel'] as String,
        imageUrl: json['imageUrl'] as String,
      );
}

class WorkoutFilter {
  const WorkoutFilter({required this.id, required this.name});

  final String id;
  final String name;

  factory WorkoutFilter.fromJson(Map<String, dynamic> json) => WorkoutFilter(
        id: json['id'] as String,
        name: json['name'] as String,
      );
}

class Workout {
  const Workout({
    required this.id,
    required this.title,
    required this.calories,
    required this.durationMinutes,
    required this.isPro,
    required this.imageUrl,
  });

  final String id;
  final String title;
  final int calories;
  final int durationMinutes;
  final bool isPro;
  final String imageUrl;

  factory Workout.fromJson(Map<String, dynamic> json) => Workout(
        id: json['id'] as String,
        title: json['title'] as String,
        calories: json['calories'] as int,
        durationMinutes: json['durationMinutes'] as int,
        isPro: json['isPro'] as bool,
        imageUrl: json['imageUrl'] as String,
      );
}

class Feed {
  const Feed({
    required this.date,
    required this.greeting,
    required this.hasUnreadNotifications,
    required this.challenge,
    required this.featuredPlans,
    required this.filters,
    required this.workouts,
  });

  final String date;
  final String greeting;
  final bool hasUnreadNotifications;
  final DailyChallenge challenge;
  final List<FeaturedPlan> featuredPlans;
  final List<WorkoutFilter> filters;
  final List<Workout> workouts;

  factory Feed.fromJson(Map<String, dynamic> json) {
    final header = json['header'] as Map<String, dynamic>;
    final notification = header['notification'] as Map<String, dynamic>?;
    final programs = json['workoutPrograms'] as Map<String, dynamic>;

    return Feed(
      date: header['date'] as String,
      greeting: header['greeting'] as String,
      hasUnreadNotifications: notification?['hasUnread'] as bool? ?? false,
      challenge: DailyChallenge.fromJson(
          json['todaysChallenge'] as Map<String, dynamic>),
      featuredPlans: (json['featuredPlans'] as List<dynamic>)
          .map((e) => FeaturedPlan.fromJson(e as Map<String, dynamic>))
          .toList(),
      filters: (programs['filters'] as List<dynamic>)
          .map((e) => WorkoutFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      workouts: (programs['items'] as List<dynamic>)
          .map((e) => Workout.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class Amenity {
  const Amenity({required this.id, required this.name});

  final String id;
  final String name;

  factory Amenity.fromJson(Map<String, dynamic> json) => Amenity(
        id: json['id'] as String,
        name: json['name'] as String,
      );
}

class GymDetails {
  const GymDetails({
    required this.id,
    required this.name,
    required this.location,
    required this.heroImageUrl,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.amenities,
    required this.priceAmount,
    required this.pricePeriod,
    required this.reserveLabel,
    required this.reserveEnabled,
  });

  final String id;
  final String name;
  final String location;
  final String heroImageUrl;
  final double rating;
  final int reviewCount;
  final String description;
  final List<Amenity> amenities;
  final double priceAmount;
  final String pricePeriod;
  final String reserveLabel;
  final bool reserveEnabled;

  // JSON-ul paginii de detalii are două părți: "gym" și "actions".
  factory GymDetails.fromJson(Map<String, dynamic> json) {
    final gym = json['gym'] as Map<String, dynamic>;
    final pricing = gym['pricing'] as Map<String, dynamic>;
    final actions = json['actions'] as Map<String, dynamic>?;
    final reserve = actions?['reserve'] as Map<String, dynamic>?;

    return GymDetails(
      id: gym['id'] as String,
      name: gym['name'] as String,
      location: gym['location'] as String,
      heroImageUrl: gym['heroImageUrl'] as String,
      rating: (gym['rating'] as num).toDouble(),
      reviewCount: gym['reviewCount'] as int,
      description: gym['description'] as String,
      amenities: (gym['amenities'] as List<dynamic>)
          .map((e) => Amenity.fromJson(e as Map<String, dynamic>))
          .toList(),
      priceAmount: (pricing['amount'] as num).toDouble(),
      pricePeriod: pricing['period'] as String,
      reserveLabel: reserve?['label'] as String? ?? 'Reserve',
      reserveEnabled: reserve?['enabled'] as bool? ?? true,
    );
  }
}
