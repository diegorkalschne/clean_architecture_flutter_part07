import '../standing-entry/standing_entry_entity.dart';

class StandingEntity {
  StandingEntity({
    required this.name,
    required this.seasonDisplay,
    required this.entries,
  });

  final String name;
  final String seasonDisplay;
  final List<StandingEntryEntity> entries;
}
