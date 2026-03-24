import '../../../model/season/season_model.dart';

abstract class ISeasonRemoteDatasource {
  Future<List<SeasonModel>> fetchSeasons(String leagueId);
}
