import '../../../model/standing/standing_model.dart';

abstract class IStandingRemoteDatasource {
  Future<StandingModel> fetchStandingsBySeason(String leagueId, int seasonYear);
}
