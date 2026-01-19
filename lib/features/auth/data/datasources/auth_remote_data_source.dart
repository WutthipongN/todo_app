import 'dart:async';
import 'dart:convert';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:todo_app/core/error/exceptions.dart';
import 'package:todo_app/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signInWithGoogle();
  Future<UserModel> signInWithApple();
  Future<void> signOut();
  Future<UserModel?> getCurrentUser();
  Stream<UserModel?> get authStateChanges;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final GoogleSignIn _googleSignIn;
  final SharedPreferences _prefs;
  final StreamController<UserModel?> _authStateController =
      StreamController<UserModel?>.broadcast();

  static const String _userKey = 'cached_user';
  static const String _providerKey = 'auth_provider';

  UserModel? _currentUser;
  String? _lastSignInProvider;

  AuthRemoteDataSourceImpl({
    required SharedPreferences prefs,
    GoogleSignIn? googleSignIn,
  })  : _prefs = prefs,
        _googleSignIn = googleSignIn ?? GoogleSignIn(scopes: ['email', 'profile']);

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      // Disconnect first to force showing account picker every time
      await _googleSignIn.signOut();

      final GoogleSignInAccount? account = await _googleSignIn.signIn();

      if (account == null) {
        throw AuthException('Google Sign In was cancelled');
      }

      final user = UserModel.fromGoogleSignIn(
        id: account.id,
        email: account.email,
        displayName: account.displayName,
        photoUrl: account.photoUrl,
      );

      _currentUser = user;
      _lastSignInProvider = 'google';
      await _cacheUser(user, 'google');
      _authStateController.add(user);

      return user;
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException('Google Sign In failed: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> signInWithApple() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      // Apple only returns email and name on first sign in
      // After that, it returns null for these fields
      final String userId = credential.userIdentifier ?? '';
      final String email = credential.email ?? '$userId@privaterelay.appleid.com';
      final String? displayName = _getAppleDisplayName(credential);

      final user = UserModel(
        id: userId,
        email: email,
        displayName: displayName,
        photoUrl: null,
      );

      _currentUser = user;
      _lastSignInProvider = 'apple';
      await _cacheUser(user, 'apple');
      _authStateController.add(user);

      return user;
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) {
        throw AuthException('Apple Sign In was cancelled');
      }
      throw AuthException('Apple Sign In failed: ${e.message}');
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException('Apple Sign In failed: ${e.toString()}');
    }
  }

  String? _getAppleDisplayName(AuthorizationCredentialAppleID credential) {
    final givenName = credential.givenName;
    final familyName = credential.familyName;

    if (givenName != null || familyName != null) {
      return [givenName, familyName].where((n) => n != null).join(' ').trim();
    }
    return null;
  }

  @override
  Future<void> signOut() async {
    try {
      if (_lastSignInProvider == 'google') {
        await _googleSignIn.signOut();
      }
      // Apple doesn't have a sign out method - just clear local state
      _currentUser = null;
      _lastSignInProvider = null;
      await _clearCachedUser();
      _authStateController.add(null);
    } catch (e) {
      throw AuthException('Sign out failed: ${e.toString()}');
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    if (_currentUser != null) {
      return _currentUser;
    }

    try {
      // First, try to load from cache
      final cachedUser = await _getCachedUser();
      if (cachedUser != null) {
        _currentUser = cachedUser;
        _lastSignInProvider = _prefs.getString(_providerKey);
        return _currentUser;
      }

      // Then try Google silent sign in
      final account = _googleSignIn.currentUser;
      if (account != null) {
        _currentUser = UserModel.fromGoogleSignIn(
          id: account.id,
          email: account.email,
          displayName: account.displayName,
          photoUrl: account.photoUrl,
        );
        _lastSignInProvider = 'google';
        await _cacheUser(_currentUser!, 'google');
        return _currentUser;
      }

      // Try silent sign in for Google
      final silentAccount = await _googleSignIn.signInSilently();
      if (silentAccount != null) {
        _currentUser = UserModel.fromGoogleSignIn(
          id: silentAccount.id,
          email: silentAccount.email,
          displayName: silentAccount.displayName,
          photoUrl: silentAccount.photoUrl,
        );
        _lastSignInProvider = 'google';
        await _cacheUser(_currentUser!, 'google');
        return _currentUser;
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  // Helper methods for caching
  Future<void> _cacheUser(UserModel user, String provider) async {
    final userJson = jsonEncode(user.toJson());
    await _prefs.setString(_userKey, userJson);
    await _prefs.setString(_providerKey, provider);
  }

  Future<UserModel?> _getCachedUser() async {
    final userJson = _prefs.getString(_userKey);
    if (userJson != null) {
      try {
        final Map<String, dynamic> json = jsonDecode(userJson);
        return UserModel.fromJson(json);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  Future<void> _clearCachedUser() async {
    await _prefs.remove(_userKey);
    await _prefs.remove(_providerKey);
  }

  @override
  Stream<UserModel?> get authStateChanges => _authStateController.stream;

  void dispose() {
    _authStateController.close();
  }
}
