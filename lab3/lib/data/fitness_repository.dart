import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/fitness_models.dart';

// Citește fișierul JSON din proiect (assets) în mod asincron.
class FitnessRepository {
  FitnessRepository({this.assetPath = 'assets/data/fitness.json'});

  final String assetPath;
  Map<String, dynamic>? _cache;

  Future<Map<String, dynamic>> _loadJson() async {
    if (_cache != null) return _cache!;

    // O mică întârziere ca să se vadă starea de Loading.
    await Future<void>.delayed(const Duration(milliseconds: 800));
    final raw = await rootBundle.loadString(assetPath);
    _cache = jsonDecode(raw) as Map<String, dynamic>;
    return _cache!;
  }

  Future<Feed> loadFeed() async {
    final json = await _loadJson();
    return Feed.fromJson(json['fitnessHomePage'] as Map<String, dynamic>);
  }

  Future<GymDetails> loadGymDetails() async {
    final json = await _loadJson();
    return GymDetails.fromJson(
        json['fitnessGymDetailsPage'] as Map<String, dynamic>);
  }
}
