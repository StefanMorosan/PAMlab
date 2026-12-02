import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import 'core/app_colors.dart';
import 'data/datasources/fitness_remote_data_source.dart';
import 'data/repositories/fitness_repository_impl.dart';
import 'domain/repositories/fitness_repository.dart';
import 'domain/usecases/get_feed.dart';
import 'domain/usecases/get_gym_details.dart';
import 'presentation/cubit/home_cubit.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  // Conectăm straturile: HTTP -> DataSource -> Repository -> UseCase -> Cubit -> UI
  final FitnessRepository repository = FitnessRepositoryImpl(
    FitnessRemoteDataSourceImpl(client: http.Client()),
  );

  runApp(FitnessApp(
    getFeed: GetFeed(repository),
    getGymDetails: GetGymDetails(repository),
  ));
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({
    super.key,
    required this.getFeed,
    required this.getGymDetails,
  });

  final GetFeed getFeed;
  final GetGymDetails getGymDetails;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: getFeed),
        RepositoryProvider.value(value: getGymDetails),
      ],
      child: BlocProvider(
        create: (_) => HomeCubit(getFeed)..load(),
        child: MaterialApp(
          title: 'Fitness',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
