import '../../../../../core/network/ihttp_client.dart';
import '../../../model/league/league_model.dart';
import '../../endpoints.dart';
import 'ileague_remote_datasource.dart';

class LeagueRemoteDatasourceImplementation implements ILeagueRemoteDataSource {
  LeagueRemoteDatasourceImplementation(this.client);

  final IHttpClient client;

  @override
  Future<List<LeagueModel>> fetchLeagues() async {
    final response = await client.get(Endpoints.getLeagues);

    List data = response['data'];

    return data.map((e) => LeagueModel.fromJson(e)).toList();
  }
}





// class LeagueRemoteDatasourceImplementation implements ILeagueRemoteDataSource {


//   @override
//   Future<List<LeagueModel>> fetchLeagues() async {
//     final response = await client.get(Endpoints.getLeagues);

//     List data = response['data'];

//     return data.map((e) => LeagueModel.fromJson(e)).toList();
//   }
// }
