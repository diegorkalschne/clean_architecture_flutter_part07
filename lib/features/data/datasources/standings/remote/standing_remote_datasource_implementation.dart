import '../../../../../core/network/ihttp_client.dart';
import '../../../model/standing/standing_model.dart';
import '../../endpoints.dart';
import 'istanding_remote_datasource.dart';

class StandingRemoteDatasourceImplementation implements IStandingRemoteDatasource {
  StandingRemoteDatasourceImplementation(this.client);

  final IHttpClient client;

  @override
  Future<StandingModel> fetchStandingsBySeason(String leagueId, int seasonYear) async {
    Map params = {
      'season': seasonYear,
    };

    final response = await client.get(
      Endpoints.getStandingsByLeague(leagueId),
      params: params,
    );

    Map data = response['data'];

    return StandingModel.fromJson(data);
  }
}
