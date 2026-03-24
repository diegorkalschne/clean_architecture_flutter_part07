import '../../../domain/entities/standing/standing_entity.dart';
import '../standing-entry/standing_entry_model.dart';

class StandingModel {
  StandingModel({
    required this.name,
    required this.seasonDisplay,
    required this.entries,
  });

  factory StandingModel.fromEntity(StandingEntity entity) {
    return StandingModel(
      name: entity.name,
      seasonDisplay: entity.seasonDisplay,
      entries: entity.entries.map((e) => StandingEntryModel.fromEntity(e)).toList(),
    );
  }

  factory StandingModel.fromJson(Map json) {
    return StandingModel(
      name: json['name'],
      seasonDisplay: json['seasonDisplay'],
      entries: (json['standings'] as List).map((e) => StandingEntryModel.fromJson(e)).toList(),
    );
  }

  final String name;
  final String seasonDisplay;
  final List<StandingEntryModel> entries;

  StandingEntity toEntity() {
    return StandingEntity(
      name: name,
      seasonDisplay: seasonDisplay,
      entries: entries.map((e) => e.toEntity()).toList(),
    );
  }

  Map toJson() {
    return {
      'name': name,
      'seasonDisplay': seasonDisplay,
      'standings': entries.map((e) => e.toJson()).toList(),
    };
  }
}
