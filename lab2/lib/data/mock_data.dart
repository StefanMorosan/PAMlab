import '../models/fitness_models.dart';

// Datele sunt scrise direct în cod (static). În lab 3 vin din JSON, în lab 4 din API.

const homeFeed = Feed(
  date: 'Friday, 20 May',
  greeting: 'Good Morning',
  hasUnreadNotifications: true,
  challenge: DailyChallenge(
    title: "Today's Challenge",
    activity: 'Running',
    completed: 15,
    total: 20,
    progress: 0.75,
  ),
  featuredPlans: [
    FeaturedPlan(
      id: 'fp001',
      title: 'Massive Upper Body',
      duration: '5 week',
      frequency: '4x/week',
      actionLabel: 'Start Now',
      imageUrl:
          'https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?auto=format&fit=crop&w=1000&q=85',
    ),
    FeaturedPlan(
      id: 'fp002',
      title: 'Strong & Fit',
      duration: '6 week',
      frequency: '3x/week',
      actionLabel: 'Start Now',
      imageUrl:
          'https://images.unsplash.com/photo-1581009146145-b5ef050c2e1a?auto=format&fit=crop&w=1000&q=85',
    ),
  ],
  filters: [
    WorkoutFilter(id: 'all', name: 'All Type'),
    WorkoutFilter(id: 'pilates', name: 'Pilates'),
    WorkoutFilter(id: 'cardio', name: 'Cardio'),
    WorkoutFilter(id: 'boxing', name: 'Boxing'),
    WorkoutFilter(id: 'yoga', name: 'Yoga'),
  ],
  workouts: [
    Workout(
      id: 'wp001',
      title: 'Yoga',
      calories: 210,
      durationMinutes: 120,
      isPro: false,
      imageUrl:
          'https://images.unsplash.com/photo-1518611012118-696072aa579a?auto=format&fit=crop&w=600&q=85',
    ),
    Workout(
      id: 'wp002',
      title: 'Arm Strengthening',
      calories: 210,
      durationMinutes: 120,
      isPro: true,
      imageUrl:
          'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?auto=format&fit=crop&w=600&q=85',
    ),
    Workout(
      id: 'wp003',
      title: 'Cardio Training',
      calories: 260,
      durationMinutes: 45,
      isPro: false,
      imageUrl:
          'https://images.unsplash.com/photo-1552674605-db6ffd4facb5?auto=format&fit=crop&w=600&q=85',
    ),
  ],
);

const gymDetails = GymDetails(
  id: 'gym001',
  name: 'Mid City Gym Training',
  location: 'California, New York',
  heroImageUrl:
      'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=1200&q=90',
  rating: 4.5,
  reviewCount: 1232,
  description:
      'Lorem ipsum dolor sit amet consectetur. Blandit vitae aliquet eros laoreet quam sollicitudin. Duis non euhabitant id vel nisi eget amet tellus...',
  amenities: [
    Amenity(id: 'showers', name: 'Showers'),
    Amenity(id: 'lockers', name: 'Lockers'),
  ],
  priceAmount: 69.0,
  pricePeriod: 'week',
  reserveLabel: 'Reserve',
  reserveEnabled: true,
);
