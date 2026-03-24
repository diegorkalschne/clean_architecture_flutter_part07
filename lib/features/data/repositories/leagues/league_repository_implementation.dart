import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/mixins/exception_to_failure_mapper_mixin.dart';
import '../../../domain/entities/league/league_entity.dart';
import '../../../domain/repositories/leagues/ileague_repository.dart';
import '../../datasources/leagues/remote/ileague_remote_datasource.dart';

class LeagueRepositoryImplementation with ExceptionToFailureMapper implements ILeagueRepository {
  LeagueRepositoryImplementation(this.remoteDataSource);

  final ILeagueRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, List<LeagueEntity>>> fetchLeagues() async {
    try {
      final leagues = await remoteDataSource.fetchLeagues();

      return Right(leagues.map((e) => e.toEntity()).toList());
    } catch (err) {
      return Left(mapException(err));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveLeagues(List<LeagueEntity> leagues) async {
    try {
      return Right(unit);
    } catch (err) {
      return Left(mapException(err));
    }
  }
}
