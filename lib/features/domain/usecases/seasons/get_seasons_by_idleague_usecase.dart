import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../entities/season/season_entity.dart';
import '../../repositories/seasons/iseason_repository.dart';

class GetSeasonsByIdLeagueUsecase {
  GetSeasonsByIdLeagueUsecase(this.repository);

  final ISeasonRepository repository;

  Future<Either<Failure, List<SeasonEntity>>> execute(String idLeague) async {
    if (idLeague.trim().isEmpty) {
      return Left(ValidationFailure('O ID da liga é obrigatório'));
    }

    return await repository.fetchSeasonsByLeague(idLeague);
  }
}
