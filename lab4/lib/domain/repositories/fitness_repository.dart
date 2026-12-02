import '../entities/fitness.dart';

// CONTRACTUL: domain-ul spune CE date îi trebuie, nu DE UNDE vin.
// Implementarea reală (HTTP) este în data/repositories.
abstract class FitnessRepository {
  /// Aruncă [Failure] dacă datele nu pot fi obținute.
  Future<Feed> getFeed();

  /// Aruncă [Failure] dacă datele nu pot fi obținute.
  Future<GymDetails> getGymDetails();
}
