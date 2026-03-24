import '../../../domain/entities/season/season_entity.dart';

class SeasonModel {
  SeasonModel({
    required this.year,
    required this.startDate,
    required this.endDate,
    required this.displayName,
  });

  factory SeasonModel.fromEntity(SeasonEntity entity) {
    return SeasonModel(
      year: entity.year,
      startDate: entity.startDate.toIso8601String(),
      endDate: entity.endDate.toIso8601String(),
      displayName: entity.displayName,
    );
  }

  factory SeasonModel.fromJson(Map json) {
    return SeasonModel(
      year: json['year'],
      startDate: json['startDate'],
      endDate: json['endDate'],
      displayName: json['displayName'],
    );
  }

  final int year;
  final String startDate;
  final String endDate;
  final String displayName;

  SeasonEntity toEntity() {
    return SeasonEntity(
      year: year,
      startDate: DateTime.parse(startDate),
      endDate: DateTime.parse(endDate),
      displayName: displayName,
    );
  }

  Map toJson() {
    return {
      'year': year,
      'startDate': startDate,
      'endDate': endDate,
      'displayName': displayName,
    };
  }
}
