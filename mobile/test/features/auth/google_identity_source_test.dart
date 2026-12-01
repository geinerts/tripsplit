import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in_platform_interface/google_sign_in_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:tripsplit/features/auth/data/datasources/google_identity_source.dart';

class _FakeGooglePlatform extends GoogleSignInPlatform
    with MockPlatformInterfaceMixin {
  final inits = <InitParameters>[];
  final authenticateCalls = <AuthenticateParameters>[];
  Object? authenticateError;
  String? idToken = 'id-token';

  @override
  Future<void> init(InitParameters params) async => inits.add(params);

  @override
  Future<AuthenticationResults?>? attemptLightweightAuthentication(
    AttemptLightweightAuthenticationParameters params,
  ) async => null;

  @override
  bool supportsAuthenticate() => true;

  @override
  Future<AuthenticationResults> authenticate(
    AuthenticateParameters params,
  ) async {
    authenticateCalls.add(params);
    final error = authenticateError;
    if (error != null) throw error;
    return AuthenticationResults(
      user: const GoogleSignInUserData(
        email: ' user@example.invalid ',
        id: '1',
        displayName: ' Test User ',
      ),
      authenticationTokens: AuthenticationTokenData(idToken: idToken),
    );
  }

  @override
  bool authorizationRequiresUserInteraction() => false;

  @override
  Future<ClientAuthorizationTokenData?> clientAuthorizationTokensForScopes(
    ClientAuthorizationTokensForScopesParameters params,
  ) async => throw UnimplementedError('not used by the app');

  @override
  Future<ServerAuthorizationTokenData?> serverAuthorizationTokensForScopes(
    ServerAuthorizationTokensForScopesParameters params,
  ) async => throw UnimplementedError('not used by the app');

  @override
  Future<void> signOut(SignOutParams params) async {}

  @override
  Future<void> disconnect(DisconnectParams params) async {}
}

void main() {
  late _FakeGooglePlatform platform;

  setUp(() {
    platform = _FakeGooglePlatform();
    GoogleSignInPlatform.instance = platform;
    GoogleIdentitySource.resetForTesting();
  });

  test('returns the ID token and profile, initializing once', () async {
    final first = await GoogleIdentitySource.signIn(serverClientId: ' web-id ');
    await GoogleIdentitySource.signIn(serverClientId: 'web-id');

    expect(first.idToken, 'id-token');
    expect(first.email, 'user@example.invalid');
    expect(first.displayName, 'Test User');
    expect(platform.inits, hasLength(1));
    expect(platform.inits.single.serverClientId, 'web-id');
    // Authentication only: no scopes are requested up front.
    expect(platform.authenticateCalls.first.scopeHint, isEmpty);
  });

  test('a closed account picker is reported as cancelled', () async {
    platform.authenticateError = const GoogleSignInException(
      code: GoogleSignInExceptionCode.canceled,
    );
    await expectLater(
      GoogleIdentitySource.signIn(serverClientId: 'web-id'),
      throwsA(isA<GoogleSignInCancelledException>()),
    );
  });

  test('other Google errors are passed on', () async {
    platform.authenticateError = const GoogleSignInException(
      code: GoogleSignInExceptionCode.clientConfigurationError,
    );
    await expectLater(
      GoogleIdentitySource.signIn(serverClientId: 'web-id'),
      throwsA(isA<GoogleSignInException>()),
    );
  });

  test('a missing ID token comes back empty for the page to report', () async {
    platform.idToken = null;
    final result = await GoogleIdentitySource.signIn(serverClientId: 'web-id');
    expect(result.idToken, isEmpty);
  });
}
