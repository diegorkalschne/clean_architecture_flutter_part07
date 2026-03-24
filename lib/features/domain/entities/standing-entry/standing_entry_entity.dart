import '../team-stats/team_stats_entity.dart';
import '../team/team_entity.dart';

class StandingEntryEntity {
  StandingEntryEntity({
    required this.position,
    required this.team,
    required this.stats,
  });

  final int? position;
  final TeamEntity team;
  final TeamStatsEntity stats;
}
