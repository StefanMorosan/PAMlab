// Eroarea pe care o vede restul aplicației (domain + presentation).
// Repository-ul transformă orice excepție tehnică într-un Failure.
class Failure implements Exception {
  const Failure(this.message);

  final String message;

  @override
  String toString() => message;
}
