import '../../../model/league/league_model.dart';

abstract class ILeagueRemoteDataSource {
  Future<List<LeagueModel>> fetchLeagues();
}
