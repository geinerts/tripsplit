import '../repositories/auth_repository.dart';

class LogoutSessionUseCase {
  const LogoutSessionUseCase(this._repository);

  final AuthRepository _repository;

  /// [pushToken] is this device's push token, switched off by the server too.
  Future<void> call({String? pushToken}) {
    return _repository.logoutSession(pushToken: pushToken);
  }
}
