import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/fitness_repository.dart';
import 'details_state.dart';

class DetailsCubit extends Cubit<DetailsState> {
  DetailsCubit(this._repository) : super(const DetailsState());

  final FitnessRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: DetailsStatus.loading));
    try {
      final gym = await _repository.loadGymDetails();
      emit(state.copyWith(status: DetailsStatus.success, gym: gym));
    } catch (e) {
      emit(state.copyWith(
        status: DetailsStatus.error,
        errorMessage: 'Nu s-au putut încărca detaliile.\n$e',
      ));
    }
  }

  void toggleDescription() =>
      emit(state.copyWith(descriptionExpanded: !state.descriptionExpanded));
}
