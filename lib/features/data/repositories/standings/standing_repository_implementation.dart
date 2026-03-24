import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/mixins/exception_to_failure_mapper_mixin.dart';
import '../../../domain/entities/standing/standing_entity.dart';
import '../../../domain/repositories/standings/istanding_repository.dart';
import '../../datasources/standings/remote/istanding_remote_datasource.dart';

class StandingRepositoryImplementation with ExceptionToFailureMapper implements IStandingRepository {
  StandingRepositoryImplementation(this.remoteDatasource);

  final IStandingRemoteDatasource remoteDatasource;

  @override
  Future<Either<Failure, StandingEntity>> fetchStandingsBySeason(String leagueId, int seasonYear) async {
    try {
      final standing = await remoteDatasource.fetchStandingsBySeason(leagueId, seasonYear);

      return Right(standing.toEntity());
    } catch (err) {
      return Left(mapException(err));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveStanding(StandingEntity standing) async {
    try {
      return Right(unit);
    } catch (err) {
      return Left(mapException(err));
    }
  }
}
