import '../../../../../core/network/ihttp_client.dart';
import '../../../model/season/season_model.dart';
import '../../endpoints.dart';
import 'iseason_remote_datasource.dart';

class SeasonRemoteDatasourceImplementation implements ISeasonRemoteDatasource {
  SeasonRemoteDatasourceImplementation(this.client);

  final IHttpClient client;

  @override
  Future<List<SeasonModel>> fetchSeasons(String leagueId) async {
    final response = await client.get(Endpoints.getSeasonsByLeague(leagueId));

    List data = response['data']['seasons'];

    return data.map((e) => SeasonModel.fromJson(e)).toList();
  }
}
