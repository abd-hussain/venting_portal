enum StatsGranularity {
  day('day', 'Day'),
  week('week', 'Week'),
  month('month', 'Month');

  const StatsGranularity(this.apiValue, this.label);

  final String apiValue;
  final String label;
}
