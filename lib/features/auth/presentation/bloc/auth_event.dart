import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_event.freezed.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.checkRequested() = AuthCheckRequested;
  const factory AuthEvent.googleSignInRequested() = AuthGoogleSignInRequested;
  const factory AuthEvent.appleSignInRequested() = AuthAppleSignInRequested;
  const factory AuthEvent.signOutRequested() = AuthSignOutRequested;
}
