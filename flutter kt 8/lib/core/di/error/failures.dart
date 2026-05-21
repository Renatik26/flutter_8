
abstract class Failure {
  final String message;

  Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure([String message = "Ошибка сервера"])
      : super(message);
}

class NetworkFailure extends Failure {
  NetworkFailure([String message = "Нет подключения к интернету"])
      : super(message);
}