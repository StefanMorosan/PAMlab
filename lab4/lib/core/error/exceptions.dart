// Excepție aruncată de stratul DATA când cererea HTTP eșuează.
class ServerException implements Exception {
  const ServerException(this.message);

  final String message;

  @override
  String toString() => 'ServerException: $message';
}
