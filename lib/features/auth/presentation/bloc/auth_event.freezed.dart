// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AuthEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function() googleSignInRequested,
    required TResult Function() appleSignInRequested,
    required TResult Function() signOutRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function()? googleSignInRequested,
    TResult? Function()? appleSignInRequested,
    TResult? Function()? signOutRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function()? googleSignInRequested,
    TResult Function()? appleSignInRequested,
    TResult Function()? signOutRequested,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthGoogleSignInRequested value)
    googleSignInRequested,
    required TResult Function(AuthAppleSignInRequested value)
    appleSignInRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthGoogleSignInRequested value)? googleSignInRequested,
    TResult? Function(AuthAppleSignInRequested value)? appleSignInRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthGoogleSignInRequested value)? googleSignInRequested,
    TResult Function(AuthAppleSignInRequested value)? appleSignInRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthEventCopyWith<$Res> {
  factory $AuthEventCopyWith(AuthEvent value, $Res Function(AuthEvent) then) =
      _$AuthEventCopyWithImpl<$Res, AuthEvent>;
}

/// @nodoc
class _$AuthEventCopyWithImpl<$Res, $Val extends AuthEvent>
    implements $AuthEventCopyWith<$Res> {
  _$AuthEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AuthCheckRequestedImplCopyWith<$Res> {
  factory _$$AuthCheckRequestedImplCopyWith(
    _$AuthCheckRequestedImpl value,
    $Res Function(_$AuthCheckRequestedImpl) then,
  ) = __$$AuthCheckRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthCheckRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthCheckRequestedImpl>
    implements _$$AuthCheckRequestedImplCopyWith<$Res> {
  __$$AuthCheckRequestedImplCopyWithImpl(
    _$AuthCheckRequestedImpl _value,
    $Res Function(_$AuthCheckRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthCheckRequestedImpl implements AuthCheckRequested {
  const _$AuthCheckRequestedImpl();

  @override
  String toString() {
    return 'AuthEvent.checkRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AuthCheckRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function() googleSignInRequested,
    required TResult Function() appleSignInRequested,
    required TResult Function() signOutRequested,
  }) {
    return checkRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function()? googleSignInRequested,
    TResult? Function()? appleSignInRequested,
    TResult? Function()? signOutRequested,
  }) {
    return checkRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function()? googleSignInRequested,
    TResult Function()? appleSignInRequested,
    TResult Function()? signOutRequested,
    required TResult orElse(),
  }) {
    if (checkRequested != null) {
      return checkRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthGoogleSignInRequested value)
    googleSignInRequested,
    required TResult Function(AuthAppleSignInRequested value)
    appleSignInRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
  }) {
    return checkRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthGoogleSignInRequested value)? googleSignInRequested,
    TResult? Function(AuthAppleSignInRequested value)? appleSignInRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
  }) {
    return checkRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthGoogleSignInRequested value)? googleSignInRequested,
    TResult Function(AuthAppleSignInRequested value)? appleSignInRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    required TResult orElse(),
  }) {
    if (checkRequested != null) {
      return checkRequested(this);
    }
    return orElse();
  }
}

abstract class AuthCheckRequested implements AuthEvent {
  const factory AuthCheckRequested() = _$AuthCheckRequestedImpl;
}

/// @nodoc
abstract class _$$AuthGoogleSignInRequestedImplCopyWith<$Res> {
  factory _$$AuthGoogleSignInRequestedImplCopyWith(
    _$AuthGoogleSignInRequestedImpl value,
    $Res Function(_$AuthGoogleSignInRequestedImpl) then,
  ) = __$$AuthGoogleSignInRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthGoogleSignInRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthGoogleSignInRequestedImpl>
    implements _$$AuthGoogleSignInRequestedImplCopyWith<$Res> {
  __$$AuthGoogleSignInRequestedImplCopyWithImpl(
    _$AuthGoogleSignInRequestedImpl _value,
    $Res Function(_$AuthGoogleSignInRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthGoogleSignInRequestedImpl implements AuthGoogleSignInRequested {
  const _$AuthGoogleSignInRequestedImpl();

  @override
  String toString() {
    return 'AuthEvent.googleSignInRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthGoogleSignInRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function() googleSignInRequested,
    required TResult Function() appleSignInRequested,
    required TResult Function() signOutRequested,
  }) {
    return googleSignInRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function()? googleSignInRequested,
    TResult? Function()? appleSignInRequested,
    TResult? Function()? signOutRequested,
  }) {
    return googleSignInRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function()? googleSignInRequested,
    TResult Function()? appleSignInRequested,
    TResult Function()? signOutRequested,
    required TResult orElse(),
  }) {
    if (googleSignInRequested != null) {
      return googleSignInRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthGoogleSignInRequested value)
    googleSignInRequested,
    required TResult Function(AuthAppleSignInRequested value)
    appleSignInRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
  }) {
    return googleSignInRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthGoogleSignInRequested value)? googleSignInRequested,
    TResult? Function(AuthAppleSignInRequested value)? appleSignInRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
  }) {
    return googleSignInRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthGoogleSignInRequested value)? googleSignInRequested,
    TResult Function(AuthAppleSignInRequested value)? appleSignInRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    required TResult orElse(),
  }) {
    if (googleSignInRequested != null) {
      return googleSignInRequested(this);
    }
    return orElse();
  }
}

abstract class AuthGoogleSignInRequested implements AuthEvent {
  const factory AuthGoogleSignInRequested() = _$AuthGoogleSignInRequestedImpl;
}

/// @nodoc
abstract class _$$AuthAppleSignInRequestedImplCopyWith<$Res> {
  factory _$$AuthAppleSignInRequestedImplCopyWith(
    _$AuthAppleSignInRequestedImpl value,
    $Res Function(_$AuthAppleSignInRequestedImpl) then,
  ) = __$$AuthAppleSignInRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthAppleSignInRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthAppleSignInRequestedImpl>
    implements _$$AuthAppleSignInRequestedImplCopyWith<$Res> {
  __$$AuthAppleSignInRequestedImplCopyWithImpl(
    _$AuthAppleSignInRequestedImpl _value,
    $Res Function(_$AuthAppleSignInRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthAppleSignInRequestedImpl implements AuthAppleSignInRequested {
  const _$AuthAppleSignInRequestedImpl();

  @override
  String toString() {
    return 'AuthEvent.appleSignInRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthAppleSignInRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function() googleSignInRequested,
    required TResult Function() appleSignInRequested,
    required TResult Function() signOutRequested,
  }) {
    return appleSignInRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function()? googleSignInRequested,
    TResult? Function()? appleSignInRequested,
    TResult? Function()? signOutRequested,
  }) {
    return appleSignInRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function()? googleSignInRequested,
    TResult Function()? appleSignInRequested,
    TResult Function()? signOutRequested,
    required TResult orElse(),
  }) {
    if (appleSignInRequested != null) {
      return appleSignInRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthGoogleSignInRequested value)
    googleSignInRequested,
    required TResult Function(AuthAppleSignInRequested value)
    appleSignInRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
  }) {
    return appleSignInRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthGoogleSignInRequested value)? googleSignInRequested,
    TResult? Function(AuthAppleSignInRequested value)? appleSignInRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
  }) {
    return appleSignInRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthGoogleSignInRequested value)? googleSignInRequested,
    TResult Function(AuthAppleSignInRequested value)? appleSignInRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    required TResult orElse(),
  }) {
    if (appleSignInRequested != null) {
      return appleSignInRequested(this);
    }
    return orElse();
  }
}

abstract class AuthAppleSignInRequested implements AuthEvent {
  const factory AuthAppleSignInRequested() = _$AuthAppleSignInRequestedImpl;
}

/// @nodoc
abstract class _$$AuthSignOutRequestedImplCopyWith<$Res> {
  factory _$$AuthSignOutRequestedImplCopyWith(
    _$AuthSignOutRequestedImpl value,
    $Res Function(_$AuthSignOutRequestedImpl) then,
  ) = __$$AuthSignOutRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthSignOutRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthSignOutRequestedImpl>
    implements _$$AuthSignOutRequestedImplCopyWith<$Res> {
  __$$AuthSignOutRequestedImplCopyWithImpl(
    _$AuthSignOutRequestedImpl _value,
    $Res Function(_$AuthSignOutRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthSignOutRequestedImpl implements AuthSignOutRequested {
  const _$AuthSignOutRequestedImpl();

  @override
  String toString() {
    return 'AuthEvent.signOutRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthSignOutRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function() googleSignInRequested,
    required TResult Function() appleSignInRequested,
    required TResult Function() signOutRequested,
  }) {
    return signOutRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function()? googleSignInRequested,
    TResult? Function()? appleSignInRequested,
    TResult? Function()? signOutRequested,
  }) {
    return signOutRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function()? googleSignInRequested,
    TResult Function()? appleSignInRequested,
    TResult Function()? signOutRequested,
    required TResult orElse(),
  }) {
    if (signOutRequested != null) {
      return signOutRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthGoogleSignInRequested value)
    googleSignInRequested,
    required TResult Function(AuthAppleSignInRequested value)
    appleSignInRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
  }) {
    return signOutRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthGoogleSignInRequested value)? googleSignInRequested,
    TResult? Function(AuthAppleSignInRequested value)? appleSignInRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
  }) {
    return signOutRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthGoogleSignInRequested value)? googleSignInRequested,
    TResult Function(AuthAppleSignInRequested value)? appleSignInRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    required TResult orElse(),
  }) {
    if (signOutRequested != null) {
      return signOutRequested(this);
    }
    return orElse();
  }
}

abstract class AuthSignOutRequested implements AuthEvent {
  const factory AuthSignOutRequested() = _$AuthSignOutRequestedImpl;
}
