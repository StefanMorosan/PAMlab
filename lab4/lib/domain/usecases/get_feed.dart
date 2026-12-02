import '../entities/fitness.dart';
import '../repositories/fitness_repository.dart';

// Use case: "obține datele pentru ecranul principal".
class GetFeed {
  const GetFeed(this._repository);

  final FitnessRepository _repository;

  Future<Feed> call() => _repository.getFeed();
}
