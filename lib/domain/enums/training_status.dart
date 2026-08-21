enum TrainingStatus {
  notStarted('not_started', 'Not started'),
  inProgress('in_progress', 'In progress'),
  completed('completed', 'Completed');

  const TrainingStatus(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static TrainingStatus fromApi(String value) {
    return TrainingStatus.values.firstWhere(
      (status) => status.apiValue == value,
      orElse: () => TrainingStatus.notStarted,
    );
  }
}
