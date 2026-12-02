// Modelele de date (clase simple). În lab 2 datele sunt scrise direct în cod.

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
}

class WorkoutFilter {
  const WorkoutFilter({required this.id, required this.name});

  final String id;
  final String name;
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
}

class Amenity {
  const Amenity({required this.id, required this.name});

  final String id;
  final String name;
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
}
