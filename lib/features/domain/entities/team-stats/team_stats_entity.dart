class TeamStatsEntity {
  TeamStatsEntity({
    required this.gamesPlayed,
    required this.goalsAgainst,
    required this.goalsFor,
    required this.goalDifference,
    required this.points,
    required this.wins,
    required this.draws,
    required this.losses,
  });

  final int gamesPlayed;
  final int goalsAgainst;
  final int goalsFor;
  final int goalDifference;
  final int points;
  final int wins;
  final int draws;
  final int losses;
}
