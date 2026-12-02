import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/error/exceptions.dart';
import '../../core/network/api_config.dart';
import '../models/fitness_models.dart';

// Singurul loc din aplicație care vorbește cu serverul prin HTTP.
abstract class FitnessRemoteDataSource {
  Future<FeedModel> getFeed();
  Future<GymDetailsModel> getGymDetails();
}

class FitnessRemoteDataSourceImpl implements FitnessRemoteDataSource {
  FitnessRemoteDataSourceImpl({required this.client});

  final http.Client client;

  @override
  Future<FeedModel> getFeed() async {
    final json = await _getJson(ApiConfig.feedPath);
    return FeedModel.fromJson(json);
  }

  @override
  Future<GymDetailsModel> getGymDetails() async {
    final json = await _getJson(ApiConfig.detailsPath);
    return GymDetailsModel.fromJson(json);
  }

  // GET + verificarea codului de răspuns + decodarea JSON.
  Future<Map<String, dynamic>> _getJson(String path) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}$path');

    final http.Response response;
    try {
      response = await client.get(uri).timeout(ApiConfig.timeout);
    } on TimeoutException {
      throw const ServerException(
          'Serverul nu a răspuns la timp. Încearcă din nou.');
    } catch (_) {
      throw const ServerException(
          'Nu există conexiune la server. Verifică internetul.');
    }

    if (response.statusCode != 200) {
      throw ServerException('Serverul a răspuns cu eroarea ${response.statusCode}.');
    }

    try {
      return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    } on FormatException {
      throw const ServerException('Serverul a trimis un JSON invalid.');
    }
  }
}
