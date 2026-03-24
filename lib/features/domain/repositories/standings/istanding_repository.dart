import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../entities/standing/standing_entity.dart';

abstract class IStandingRepository {
  Future<Either<Failure, StandingEntity>> fetchStandingsBySeason(String leagueId, int seasonYear);

  Future<Either<Failure, Unit>> saveStanding(StandingEntity standing);
}
