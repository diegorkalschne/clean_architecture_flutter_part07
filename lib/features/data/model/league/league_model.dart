import '../../../domain/entities/league/league_entity.dart';

class LeagueModel {
  LeagueModel({
    required this.id,
    required this.name,
    required this.logo,
  });

  factory LeagueModel.fromEntity(LeagueEntity entity) {
    return LeagueModel(
      id: entity.id,
      name: entity.name,
      logo: entity.logo,
    );
  }

  factory LeagueModel.fromJson(Map json) {
    return LeagueModel(
      id: json['id'],
      name: json['name'],
      logo: json['logos']['light'],
    );
  }

  final String id;
  final String name;
  final String logo;

  LeagueEntity toEntity() {
    return LeagueEntity(
      id: id,
      name: name,
      logo: logo,
    );
  }

  Map toJson() {
    return {
      'id': id,
      'name': name,
      'logos': {
        'light': logo,
      },
    };
  }
}
