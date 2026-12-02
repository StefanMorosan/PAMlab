import '../../core/error/exceptions.dart';
import '../../core/error/failure.dart';
import '../../domain/entities/fitness.dart';
import '../../domain/repositories/fitness_repository.dart';
import '../datasources/fitness_remote_data_source.dart';

// Implementarea contractului din domain. Transformă erorile tehnice
// (ServerException, JSON cu altă formă) în Failure pentru UI.
class FitnessRepositoryImpl implements FitnessRepository {
  FitnessRepositoryImpl(this._remote);

  final FitnessRemoteDataSource _remote;

  @override
  Future<Feed> getFeed() => _guard(_remote.getFeed);

  @override
  Future<GymDetails> getGymDetails() => _guard(_remote.getGymDetails);

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on ServerException catch (e) {
      throw Failure(e.message);
    } catch (_) {
      // De exemplu: un câmp lipsă sau de alt tip în JSON.
      throw const Failure('Datele primite de la server au un format neașteptat.');
    }
  }
}
