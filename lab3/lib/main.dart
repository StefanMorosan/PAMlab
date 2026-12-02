import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/app_colors.dart';
import 'data/fitness_repository.dart';
import 'presentation/cubit/home_cubit.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  runApp(const FitnessApp());
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Repository-ul este disponibil pentru toate ecranele.
    return RepositoryProvider(
      create: (_) => FitnessRepository(),
      child: BlocProvider(
        create: (context) => HomeCubit(context.read<FitnessRepository>())..load(),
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
