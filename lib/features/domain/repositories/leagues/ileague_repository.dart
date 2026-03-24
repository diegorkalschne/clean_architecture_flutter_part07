import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../entities/league/league_entity.dart';

abstract class ILeagueRepository {
  Future<Either<Failure, List<LeagueEntity>>> fetchLeagues();

  Future<Either<Failure, Unit>> saveLeagues(List<LeagueEntity> leagues);
}
