import '../../../domain/entities/team/team_entity.dart';

class TeamModel {
  TeamModel({
    required this.id,
    required this.location,
    required this.name,
    required this.displayName,
    required this.logo,
  });

  factory TeamModel.fromEntity(TeamEntity entity) {
    return TeamModel(
      id: entity.id,
      location: entity.location,
      name: entity.name,
      displayName: entity.displayName,
      logo: entity.logo,
    );
  }

  factory TeamModel.fromJson(Map json) {
    return TeamModel(
      id: json['id'],
      location: json['location'],
      name: json['name'],
      displayName: json['displayName'],
      logo: (json['logos'] as List).isNotEmpty ? json['logos'][0]['href'] : '',
    );
  }

  final String id;
  final String location;
  final String name;
  final String displayName;
  final String logo;

  TeamEntity toEntity() {
    return TeamEntity(
      id: id,
      location: location,
      name: name,
      displayName: displayName,
      logo: logo,
    );
  }

  Map toJson() {
    return {
      'id': id,
      'location': location,
      'name': name,
      'displayName': displayName,
      'logos': logo.isNotEmpty
          ? [
              {
                'href': logo,
              },
            ]
          : [],
    };
  }
}
