import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/error/failure.dart';
import '../../domain/usecases/get_gym_details.dart';
import 'details_state.dart';

class DetailsCubit extends Cubit<DetailsState> {
  DetailsCubit(this._getGymDetails) : super(const DetailsState());

  final GetGymDetails _getGymDetails;

  Future<void> load() async {
    emit(state.copyWith(status: DetailsStatus.loading));
    try {
      final gym = await _getGymDetails();
      emit(state.copyWith(status: DetailsStatus.success, gym: gym));
    } on Failure catch (f) {
      emit(state.copyWith(status: DetailsStatus.error, errorMessage: f.message));
    }
  }

  void toggleDescription() =>
      emit(state.copyWith(descriptionExpanded: !state.descriptionExpanded));
}
