class SeasonEntity {
  SeasonEntity({
    required this.year,
    required this.startDate,
    required this.endDate,
    required this.displayName,
  });

  final int year;
  final DateTime startDate;
  final DateTime endDate;
  final String displayName;
}
