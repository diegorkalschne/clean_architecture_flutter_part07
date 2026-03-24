import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../entities/season/season_entity.dart';

abstract class ISeasonRepository {
  Future<Either<Failure, List<SeasonEntity>>> fetchSeasonsByLeague(String leagueId);

  Future<Either<Failure, Unit>> saveSeasons(List<SeasonEntity> seasons);
}
