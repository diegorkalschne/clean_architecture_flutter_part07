import 'package:dio/dio.dart';

import '../errors/exceptions.dart';
import '../errors/failures.dart';

mixin ExceptionToFailureMapper {
  Failure mapException(Object exception) {
    if (exception is DioException) {
      exception = exception.error ?? exception;
    }

    if (exception is NetworkException) {
      return NetworkFailure('Você está sem conexão com a internet. Verifique seu Wi-Fi ou dados móveis e tente novamente.');
    }

    if (exception is TimeoutException) {
      return TimeoutFailure('A conexão demorou mais do que o esperado. Verifique sua internet e tente novamente.');
    }

    if (exception is ServerException) {
      return ServerFailure('O serviço está temporariamente indisponível. Aguarde alguns instantes e tente novamente.');
    }

    if (exception is UnauthorizedException) {
      return UnauthorizedFailure('Sua sessão expirou. Faça login novamente para continuar.');
    }

    if (exception is NotFoundException) {
      return NotFoundFailure('Não encontramos as informações solicitadas. Atualize a página ou tente novamente.');
    }

    if (exception is BadRequestException) {
      return BadRequestFailure('Não foi possível concluir a solicitação. Revise os dados informados e tente novamente.');
    }

    if (exception is ParsingException) {
      return ParsingFailure('Ocorreu um erro ao processar as informações recebidas. Tente novamente.');
    }

    if (exception is CacheException) {
      return CacheFailure('Não foi possível acessar os dados armazenados no dispositivo. Feche e abra o aplicativo novamente.');
    }

    return UnknownFailure('Ocorreu um erro inesperado. Tente novamente.');
  }
}
