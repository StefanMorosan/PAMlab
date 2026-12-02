import '../entities/fitness.dart';
import '../repositories/fitness_repository.dart';

// Use case: "obține detaliile sălii de sport".
class GetGymDetails {
  const GetGymDetails(this._repository);

  final FitnessRepository _repository;

  Future<GymDetails> call() => _repository.getGymDetails();
}
