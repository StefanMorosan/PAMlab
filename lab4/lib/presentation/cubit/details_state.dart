import '../../domain/entities/fitness.dart';

enum DetailsStatus { loading, success, error }

class DetailsState {
  const DetailsState({
    this.status = DetailsStatus.loading,
    this.gym,
    this.descriptionExpanded = false,
    this.errorMessage,
  });

  final DetailsStatus status;
  final GymDetails? gym;
  final bool descriptionExpanded;
  final String? errorMessage;

  DetailsState copyWith({
    DetailsStatus? status,
    GymDetails? gym,
    bool? descriptionExpanded,
    String? errorMessage,
  }) {
    return DetailsState(
      status: status ?? this.status,
      gym: gym ?? this.gym,
      descriptionExpanded: descriptionExpanded ?? this.descriptionExpanded,
      errorMessage: errorMessage,
    );
  }
}
