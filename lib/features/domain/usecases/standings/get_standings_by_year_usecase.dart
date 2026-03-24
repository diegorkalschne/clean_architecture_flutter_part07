import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../entities/standing/standing_entity.dart';
import '../../repositories/standings/istanding_repository.dart';

class GetStandingsByYearUsecase {
  GetStandingsByYearUsecase(this.repository);

  final IStandingRepository repository;

  Future<Either<Failure, StandingEntity>> execute(String leagueId, int year) async {
    if (year <= 2000) {
      return Left(ValidationFailure('Ano inválido'));
    }

    return await repository.fetchStandingsBySeason(leagueId, year);
  }
}
