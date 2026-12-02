import '../../domain/entities/fitness.dart';

// MODELE (stratul Data): extind entitățile și știu să se transforme
// din JSON (deserializare) și înapoi în JSON (serializare).

class DailyChallengeModel extends DailyChallenge {
  const DailyChallengeModel({
    required super.title,
    required super.activity,
    required super.completed,
    required super.total,
    required super.progress,
  });

  factory DailyChallengeModel.fromJson(Map<String, dynamic> json) =>
      DailyChallengeModel(
        title: json['title'] as String,
        activity: json['activity'] as String,
        completed: json['completed'] as int,
        total: json['total'] as int,
        progress: (json['progress'] as num).toDouble(),
      );

  factory DailyChallengeModel.fromEntity(DailyChallenge e) =>
      DailyChallengeModel(
        title: e.title,
        activity: e.activity,
        completed: e.completed,
        total: e.total,
        progress: e.progress,
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'activity': activity,
        'completed': completed,
        'total': total,
        'progress': progress,
      };
}

class FeaturedPlanModel extends FeaturedPlan {
  const FeaturedPlanModel({
    required super.id,
    required super.title,
    required super.duration,
    required super.frequency,
    required super.actionLabel,
    required super.imageUrl,
  });

  factory FeaturedPlanModel.fromJson(Map<String, dynamic> json) =>
      FeaturedPlanModel(
        id: json['id'] as String,
        title: json['title'] as String,
        duration: json['duration'] as String,
        frequency: json['frequency'] as String,
        actionLabel: json['actionLabel'] as String,
        imageUrl: json['imageUrl'] as String,
      );

  factory FeaturedPlanModel.fromEntity(FeaturedPlan e) => FeaturedPlanModel(
        id: e.id,
        title: e.title,
        duration: e.duration,
        frequency: e.frequency,
        actionLabel: e.actionLabel,
        imageUrl: e.imageUrl,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'duration': duration,
        'frequency': frequency,
        'actionLabel': actionLabel,
        'imageUrl': imageUrl,
      };
}

class WorkoutFilterModel extends WorkoutFilter {
  const WorkoutFilterModel({required super.id, required super.name});

  factory WorkoutFilterModel.fromJson(Map<String, dynamic> json) =>
      WorkoutFilterModel(
        id: json['id'] as String,
        name: json['name'] as String,
      );

  factory WorkoutFilterModel.fromEntity(WorkoutFilter e) =>
      WorkoutFilterModel(id: e.id, name: e.name);

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}

class WorkoutModel extends Workout {
  const WorkoutModel({
    required super.id,
    required super.title,
    required super.calories,
    required super.durationMinutes,
    required super.isPro,
    required super.imageUrl,
  });

  factory WorkoutModel.fromJson(Map<String, dynamic> json) => WorkoutModel(
        id: json['id'] as String,
        title: json['title'] as String,
        calories: json['calories'] as int,
        durationMinutes: json['durationMinutes'] as int,
        isPro: json['isPro'] as bool,
        imageUrl: json['imageUrl'] as String,
      );

  factory WorkoutModel.fromEntity(Workout e) => WorkoutModel(
        id: e.id,
        title: e.title,
        calories: e.calories,
        durationMinutes: e.durationMinutes,
        isPro: e.isPro,
        imageUrl: e.imageUrl,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'calories': calories,
        'durationMinutes': durationMinutes,
        'isPro': isPro,
        'imageUrl': imageUrl,
      };
}

class FeedModel extends Feed {
  const FeedModel({
    required super.date,
    required super.greeting,
    required super.hasUnreadNotifications,
    required super.challenge,
    required super.featuredPlans,
    required super.filters,
    required super.workouts,
  });

  // Răspunsul de la GET /feed
  factory FeedModel.fromJson(Map<String, dynamic> json) {
    final header = json['header'] as Map<String, dynamic>;
    final notification = header['notification'] as Map<String, dynamic>?;
    final programs = json['workoutPrograms'] as Map<String, dynamic>;

    return FeedModel(
      date: header['date'] as String,
      greeting: header['greeting'] as String,
      hasUnreadNotifications: notification?['hasUnread'] as bool? ?? false,
      challenge: DailyChallengeModel.fromJson(
          json['todaysChallenge'] as Map<String, dynamic>),
      featuredPlans: (json['featuredPlans'] as List<dynamic>)
          .map((e) => FeaturedPlanModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      filters: (programs['filters'] as List<dynamic>)
          .map((e) => WorkoutFilterModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      workouts: (programs['items'] as List<dynamic>)
          .map((e) => WorkoutModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'header': {
          'date': date,
          'greeting': greeting,
          'notification': {'hasUnread': hasUnreadNotifications},
        },
        'todaysChallenge': DailyChallengeModel.fromEntity(challenge).toJson(),
        'featuredPlans': featuredPlans
            .map((p) => FeaturedPlanModel.fromEntity(p).toJson())
            .toList(),
        'workoutPrograms': {
          'filters': filters
              .map((f) => WorkoutFilterModel.fromEntity(f).toJson())
              .toList(),
          'items':
              workouts.map((w) => WorkoutModel.fromEntity(w).toJson()).toList(),
        },
      };
}

class AmenityModel extends Amenity {
  const AmenityModel({required super.id, required super.name});

  factory AmenityModel.fromJson(Map<String, dynamic> json) => AmenityModel(
        id: json['id'] as String,
        name: json['name'] as String,
      );

  factory AmenityModel.fromEntity(Amenity e) =>
      AmenityModel(id: e.id, name: e.name);

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}

class GymDetailsModel extends GymDetails {
  const GymDetailsModel({
    required super.id,
    required super.name,
    required super.location,
    required super.heroImageUrl,
    required super.rating,
    required super.reviewCount,
    required super.description,
    required super.amenities,
    required super.priceAmount,
    required super.pricePeriod,
    required super.reserveLabel,
    required super.reserveEnabled,
  });

  // Răspunsul de la GET /feed/details: { "gym": {...}, "actions": {...} }
  factory GymDetailsModel.fromJson(Map<String, dynamic> json) {
    final gym = json['gym'] as Map<String, dynamic>;
    final pricing = gym['pricing'] as Map<String, dynamic>;
    final actions = json['actions'] as Map<String, dynamic>?;
    final reserve = actions?['reserve'] as Map<String, dynamic>?;

    return GymDetailsModel(
      id: gym['id'] as String,
      name: gym['name'] as String,
      location: gym['location'] as String,
      heroImageUrl: gym['heroImageUrl'] as String,
      rating: (gym['rating'] as num).toDouble(),
      reviewCount: gym['reviewCount'] as int,
      description: gym['description'] as String,
      amenities: (gym['amenities'] as List<dynamic>)
          .map((e) => AmenityModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      priceAmount: (pricing['amount'] as num).toDouble(),
      pricePeriod: pricing['period'] as String,
      reserveLabel: reserve?['label'] as String? ?? 'Reserve',
      reserveEnabled: reserve?['enabled'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
        'gym': {
          'id': id,
          'name': name,
          'location': location,
          'heroImageUrl': heroImageUrl,
          'rating': rating,
          'reviewCount': reviewCount,
          'description': description,
          'amenities':
              amenities.map((a) => AmenityModel.fromEntity(a).toJson()).toList(),
          'pricing': {'amount': priceAmount, 'period': pricePeriod},
        },
        'actions': {
          'reserve': {'label': reserveLabel, 'enabled': reserveEnabled},
        },
      };
}
