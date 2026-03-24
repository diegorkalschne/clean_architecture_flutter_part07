import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/mixins/exception_to_failure_mapper_mixin.dart';
import '../../../domain/entities/season/season_entity.dart';
import '../../../domain/repositories/seasons/iseason_repository.dart';
import '../../datasources/seasons/remote/iseason_remote_datasource.dart';

class SeasonRepositoryImplementation with ExceptionToFailureMapper implements ISeasonRepository {
  SeasonRepositoryImplementation(this.remoteDatasource);

  final ISeasonRemoteDatasource remoteDatasource;

  @override
  Future<Either<Failure, List<SeasonEntity>>> fetchSeasonsByLeague(String leagueId) async {
    try {
      final seasons = await remoteDatasource.fetchSeasons(leagueId);

      return Right(seasons.map((e) => e.toEntity()).toList());
    } catch (err) {
      return Left(mapException(err));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveSeasons(List<SeasonEntity> seasons) async {
    try {
      return Right(unit);
    } catch (err) {
      return Left(mapException(err));
    }
  }
}
