import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../entities/league/league_entity.dart';
import '../../repositories/leagues/ileague_repository.dart';

class GetLeaguesUsecase {
  GetLeaguesUsecase(this.repository);

  final ILeagueRepository repository;

  Future<Either<Failure, List<LeagueEntity>>> execute() async {
    return await repository.fetchLeagues();
  }
}
