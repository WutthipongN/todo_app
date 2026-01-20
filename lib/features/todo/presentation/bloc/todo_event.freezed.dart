// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'todo_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TodoEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )
    added,
    required TResult Function(TodoEntity todo) updated,
    required TResult Function(String id) deleted,
    required TResult Function(String id) statusToggled,
    required TResult Function(DateTime date) dateChanged,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult? Function(TodoEntity todo)? updated,
    TResult? Function(String id)? deleted,
    TResult? Function(String id)? statusToggled,
    TResult? Function(DateTime date)? dateChanged,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult Function(TodoEntity todo)? updated,
    TResult Function(String id)? deleted,
    TResult Function(String id)? statusToggled,
    TResult Function(DateTime date)? dateChanged,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TodoLoadRequested value) loadRequested,
    required TResult Function(TodoAdded value) added,
    required TResult Function(TodoUpdated value) updated,
    required TResult Function(TodoDeleted value) deleted,
    required TResult Function(TodoStatusToggled value) statusToggled,
    required TResult Function(TodoDateChanged value) dateChanged,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TodoLoadRequested value)? loadRequested,
    TResult? Function(TodoAdded value)? added,
    TResult? Function(TodoUpdated value)? updated,
    TResult? Function(TodoDeleted value)? deleted,
    TResult? Function(TodoStatusToggled value)? statusToggled,
    TResult? Function(TodoDateChanged value)? dateChanged,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TodoLoadRequested value)? loadRequested,
    TResult Function(TodoAdded value)? added,
    TResult Function(TodoUpdated value)? updated,
    TResult Function(TodoDeleted value)? deleted,
    TResult Function(TodoStatusToggled value)? statusToggled,
    TResult Function(TodoDateChanged value)? dateChanged,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TodoEventCopyWith<$Res> {
  factory $TodoEventCopyWith(TodoEvent value, $Res Function(TodoEvent) then) =
      _$TodoEventCopyWithImpl<$Res, TodoEvent>;
}

/// @nodoc
class _$TodoEventCopyWithImpl<$Res, $Val extends TodoEvent>
    implements $TodoEventCopyWith<$Res> {
  _$TodoEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$TodoLoadRequestedImplCopyWith<$Res> {
  factory _$$TodoLoadRequestedImplCopyWith(
    _$TodoLoadRequestedImpl value,
    $Res Function(_$TodoLoadRequestedImpl) then,
  ) = __$$TodoLoadRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TodoLoadRequestedImplCopyWithImpl<$Res>
    extends _$TodoEventCopyWithImpl<$Res, _$TodoLoadRequestedImpl>
    implements _$$TodoLoadRequestedImplCopyWith<$Res> {
  __$$TodoLoadRequestedImplCopyWithImpl(
    _$TodoLoadRequestedImpl _value,
    $Res Function(_$TodoLoadRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TodoLoadRequestedImpl implements TodoLoadRequested {
  const _$TodoLoadRequestedImpl();

  @override
  String toString() {
    return 'TodoEvent.loadRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TodoLoadRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )
    added,
    required TResult Function(TodoEntity todo) updated,
    required TResult Function(String id) deleted,
    required TResult Function(String id) statusToggled,
    required TResult Function(DateTime date) dateChanged,
  }) {
    return loadRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult? Function(TodoEntity todo)? updated,
    TResult? Function(String id)? deleted,
    TResult? Function(String id)? statusToggled,
    TResult? Function(DateTime date)? dateChanged,
  }) {
    return loadRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult Function(TodoEntity todo)? updated,
    TResult Function(String id)? deleted,
    TResult Function(String id)? statusToggled,
    TResult Function(DateTime date)? dateChanged,
    required TResult orElse(),
  }) {
    if (loadRequested != null) {
      return loadRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TodoLoadRequested value) loadRequested,
    required TResult Function(TodoAdded value) added,
    required TResult Function(TodoUpdated value) updated,
    required TResult Function(TodoDeleted value) deleted,
    required TResult Function(TodoStatusToggled value) statusToggled,
    required TResult Function(TodoDateChanged value) dateChanged,
  }) {
    return loadRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TodoLoadRequested value)? loadRequested,
    TResult? Function(TodoAdded value)? added,
    TResult? Function(TodoUpdated value)? updated,
    TResult? Function(TodoDeleted value)? deleted,
    TResult? Function(TodoStatusToggled value)? statusToggled,
    TResult? Function(TodoDateChanged value)? dateChanged,
  }) {
    return loadRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TodoLoadRequested value)? loadRequested,
    TResult Function(TodoAdded value)? added,
    TResult Function(TodoUpdated value)? updated,
    TResult Function(TodoDeleted value)? deleted,
    TResult Function(TodoStatusToggled value)? statusToggled,
    TResult Function(TodoDateChanged value)? dateChanged,
    required TResult orElse(),
  }) {
    if (loadRequested != null) {
      return loadRequested(this);
    }
    return orElse();
  }
}

abstract class TodoLoadRequested implements TodoEvent {
  const factory TodoLoadRequested() = _$TodoLoadRequestedImpl;
}

/// @nodoc
abstract class _$$TodoAddedImplCopyWith<$Res> {
  factory _$$TodoAddedImplCopyWith(
    _$TodoAddedImpl value,
    $Res Function(_$TodoAddedImpl) then,
  ) = __$$TodoAddedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String title,
    String? description,
    TodoPriority priority,
    DateTime? dueDate,
  });
}

/// @nodoc
class __$$TodoAddedImplCopyWithImpl<$Res>
    extends _$TodoEventCopyWithImpl<$Res, _$TodoAddedImpl>
    implements _$$TodoAddedImplCopyWith<$Res> {
  __$$TodoAddedImplCopyWithImpl(
    _$TodoAddedImpl _value,
    $Res Function(_$TodoAddedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = freezed,
    Object? priority = null,
    Object? dueDate = freezed,
  }) {
    return _then(
      _$TodoAddedImpl(
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        priority: null == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as TodoPriority,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

class _$TodoAddedImpl implements TodoAdded {
  const _$TodoAddedImpl({
    required this.title,
    this.description,
    this.priority = TodoPriority.medium,
    this.dueDate,
  });

  @override
  final String title;
  @override
  final String? description;
  @override
  @JsonKey()
  final TodoPriority priority;
  @override
  final DateTime? dueDate;

  @override
  String toString() {
    return 'TodoEvent.added(title: $title, description: $description, priority: $priority, dueDate: $dueDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TodoAddedImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, title, description, priority, dueDate);

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TodoAddedImplCopyWith<_$TodoAddedImpl> get copyWith =>
      __$$TodoAddedImplCopyWithImpl<_$TodoAddedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )
    added,
    required TResult Function(TodoEntity todo) updated,
    required TResult Function(String id) deleted,
    required TResult Function(String id) statusToggled,
    required TResult Function(DateTime date) dateChanged,
  }) {
    return added(title, description, priority, dueDate);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult? Function(TodoEntity todo)? updated,
    TResult? Function(String id)? deleted,
    TResult? Function(String id)? statusToggled,
    TResult? Function(DateTime date)? dateChanged,
  }) {
    return added?.call(title, description, priority, dueDate);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult Function(TodoEntity todo)? updated,
    TResult Function(String id)? deleted,
    TResult Function(String id)? statusToggled,
    TResult Function(DateTime date)? dateChanged,
    required TResult orElse(),
  }) {
    if (added != null) {
      return added(title, description, priority, dueDate);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TodoLoadRequested value) loadRequested,
    required TResult Function(TodoAdded value) added,
    required TResult Function(TodoUpdated value) updated,
    required TResult Function(TodoDeleted value) deleted,
    required TResult Function(TodoStatusToggled value) statusToggled,
    required TResult Function(TodoDateChanged value) dateChanged,
  }) {
    return added(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TodoLoadRequested value)? loadRequested,
    TResult? Function(TodoAdded value)? added,
    TResult? Function(TodoUpdated value)? updated,
    TResult? Function(TodoDeleted value)? deleted,
    TResult? Function(TodoStatusToggled value)? statusToggled,
    TResult? Function(TodoDateChanged value)? dateChanged,
  }) {
    return added?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TodoLoadRequested value)? loadRequested,
    TResult Function(TodoAdded value)? added,
    TResult Function(TodoUpdated value)? updated,
    TResult Function(TodoDeleted value)? deleted,
    TResult Function(TodoStatusToggled value)? statusToggled,
    TResult Function(TodoDateChanged value)? dateChanged,
    required TResult orElse(),
  }) {
    if (added != null) {
      return added(this);
    }
    return orElse();
  }
}

abstract class TodoAdded implements TodoEvent {
  const factory TodoAdded({
    required final String title,
    final String? description,
    final TodoPriority priority,
    final DateTime? dueDate,
  }) = _$TodoAddedImpl;

  String get title;
  String? get description;
  TodoPriority get priority;
  DateTime? get dueDate;

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TodoAddedImplCopyWith<_$TodoAddedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TodoUpdatedImplCopyWith<$Res> {
  factory _$$TodoUpdatedImplCopyWith(
    _$TodoUpdatedImpl value,
    $Res Function(_$TodoUpdatedImpl) then,
  ) = __$$TodoUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TodoEntity todo});

  $TodoEntityCopyWith<$Res> get todo;
}

/// @nodoc
class __$$TodoUpdatedImplCopyWithImpl<$Res>
    extends _$TodoEventCopyWithImpl<$Res, _$TodoUpdatedImpl>
    implements _$$TodoUpdatedImplCopyWith<$Res> {
  __$$TodoUpdatedImplCopyWithImpl(
    _$TodoUpdatedImpl _value,
    $Res Function(_$TodoUpdatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? todo = null}) {
    return _then(
      _$TodoUpdatedImpl(
        todo: null == todo
            ? _value.todo
            : todo // ignore: cast_nullable_to_non_nullable
                  as TodoEntity,
      ),
    );
  }

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TodoEntityCopyWith<$Res> get todo {
    return $TodoEntityCopyWith<$Res>(_value.todo, (value) {
      return _then(_value.copyWith(todo: value));
    });
  }
}

/// @nodoc

class _$TodoUpdatedImpl implements TodoUpdated {
  const _$TodoUpdatedImpl({required this.todo});

  @override
  final TodoEntity todo;

  @override
  String toString() {
    return 'TodoEvent.updated(todo: $todo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TodoUpdatedImpl &&
            (identical(other.todo, todo) || other.todo == todo));
  }

  @override
  int get hashCode => Object.hash(runtimeType, todo);

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TodoUpdatedImplCopyWith<_$TodoUpdatedImpl> get copyWith =>
      __$$TodoUpdatedImplCopyWithImpl<_$TodoUpdatedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )
    added,
    required TResult Function(TodoEntity todo) updated,
    required TResult Function(String id) deleted,
    required TResult Function(String id) statusToggled,
    required TResult Function(DateTime date) dateChanged,
  }) {
    return updated(todo);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult? Function(TodoEntity todo)? updated,
    TResult? Function(String id)? deleted,
    TResult? Function(String id)? statusToggled,
    TResult? Function(DateTime date)? dateChanged,
  }) {
    return updated?.call(todo);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult Function(TodoEntity todo)? updated,
    TResult Function(String id)? deleted,
    TResult Function(String id)? statusToggled,
    TResult Function(DateTime date)? dateChanged,
    required TResult orElse(),
  }) {
    if (updated != null) {
      return updated(todo);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TodoLoadRequested value) loadRequested,
    required TResult Function(TodoAdded value) added,
    required TResult Function(TodoUpdated value) updated,
    required TResult Function(TodoDeleted value) deleted,
    required TResult Function(TodoStatusToggled value) statusToggled,
    required TResult Function(TodoDateChanged value) dateChanged,
  }) {
    return updated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TodoLoadRequested value)? loadRequested,
    TResult? Function(TodoAdded value)? added,
    TResult? Function(TodoUpdated value)? updated,
    TResult? Function(TodoDeleted value)? deleted,
    TResult? Function(TodoStatusToggled value)? statusToggled,
    TResult? Function(TodoDateChanged value)? dateChanged,
  }) {
    return updated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TodoLoadRequested value)? loadRequested,
    TResult Function(TodoAdded value)? added,
    TResult Function(TodoUpdated value)? updated,
    TResult Function(TodoDeleted value)? deleted,
    TResult Function(TodoStatusToggled value)? statusToggled,
    TResult Function(TodoDateChanged value)? dateChanged,
    required TResult orElse(),
  }) {
    if (updated != null) {
      return updated(this);
    }
    return orElse();
  }
}

abstract class TodoUpdated implements TodoEvent {
  const factory TodoUpdated({required final TodoEntity todo}) =
      _$TodoUpdatedImpl;

  TodoEntity get todo;

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TodoUpdatedImplCopyWith<_$TodoUpdatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TodoDeletedImplCopyWith<$Res> {
  factory _$$TodoDeletedImplCopyWith(
    _$TodoDeletedImpl value,
    $Res Function(_$TodoDeletedImpl) then,
  ) = __$$TodoDeletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$TodoDeletedImplCopyWithImpl<$Res>
    extends _$TodoEventCopyWithImpl<$Res, _$TodoDeletedImpl>
    implements _$$TodoDeletedImplCopyWith<$Res> {
  __$$TodoDeletedImplCopyWithImpl(
    _$TodoDeletedImpl _value,
    $Res Function(_$TodoDeletedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$TodoDeletedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$TodoDeletedImpl implements TodoDeleted {
  const _$TodoDeletedImpl({required this.id});

  @override
  final String id;

  @override
  String toString() {
    return 'TodoEvent.deleted(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TodoDeletedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TodoDeletedImplCopyWith<_$TodoDeletedImpl> get copyWith =>
      __$$TodoDeletedImplCopyWithImpl<_$TodoDeletedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )
    added,
    required TResult Function(TodoEntity todo) updated,
    required TResult Function(String id) deleted,
    required TResult Function(String id) statusToggled,
    required TResult Function(DateTime date) dateChanged,
  }) {
    return deleted(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult? Function(TodoEntity todo)? updated,
    TResult? Function(String id)? deleted,
    TResult? Function(String id)? statusToggled,
    TResult? Function(DateTime date)? dateChanged,
  }) {
    return deleted?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult Function(TodoEntity todo)? updated,
    TResult Function(String id)? deleted,
    TResult Function(String id)? statusToggled,
    TResult Function(DateTime date)? dateChanged,
    required TResult orElse(),
  }) {
    if (deleted != null) {
      return deleted(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TodoLoadRequested value) loadRequested,
    required TResult Function(TodoAdded value) added,
    required TResult Function(TodoUpdated value) updated,
    required TResult Function(TodoDeleted value) deleted,
    required TResult Function(TodoStatusToggled value) statusToggled,
    required TResult Function(TodoDateChanged value) dateChanged,
  }) {
    return deleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TodoLoadRequested value)? loadRequested,
    TResult? Function(TodoAdded value)? added,
    TResult? Function(TodoUpdated value)? updated,
    TResult? Function(TodoDeleted value)? deleted,
    TResult? Function(TodoStatusToggled value)? statusToggled,
    TResult? Function(TodoDateChanged value)? dateChanged,
  }) {
    return deleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TodoLoadRequested value)? loadRequested,
    TResult Function(TodoAdded value)? added,
    TResult Function(TodoUpdated value)? updated,
    TResult Function(TodoDeleted value)? deleted,
    TResult Function(TodoStatusToggled value)? statusToggled,
    TResult Function(TodoDateChanged value)? dateChanged,
    required TResult orElse(),
  }) {
    if (deleted != null) {
      return deleted(this);
    }
    return orElse();
  }
}

abstract class TodoDeleted implements TodoEvent {
  const factory TodoDeleted({required final String id}) = _$TodoDeletedImpl;

  String get id;

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TodoDeletedImplCopyWith<_$TodoDeletedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TodoStatusToggledImplCopyWith<$Res> {
  factory _$$TodoStatusToggledImplCopyWith(
    _$TodoStatusToggledImpl value,
    $Res Function(_$TodoStatusToggledImpl) then,
  ) = __$$TodoStatusToggledImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$TodoStatusToggledImplCopyWithImpl<$Res>
    extends _$TodoEventCopyWithImpl<$Res, _$TodoStatusToggledImpl>
    implements _$$TodoStatusToggledImplCopyWith<$Res> {
  __$$TodoStatusToggledImplCopyWithImpl(
    _$TodoStatusToggledImpl _value,
    $Res Function(_$TodoStatusToggledImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$TodoStatusToggledImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$TodoStatusToggledImpl implements TodoStatusToggled {
  const _$TodoStatusToggledImpl({required this.id});

  @override
  final String id;

  @override
  String toString() {
    return 'TodoEvent.statusToggled(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TodoStatusToggledImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TodoStatusToggledImplCopyWith<_$TodoStatusToggledImpl> get copyWith =>
      __$$TodoStatusToggledImplCopyWithImpl<_$TodoStatusToggledImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )
    added,
    required TResult Function(TodoEntity todo) updated,
    required TResult Function(String id) deleted,
    required TResult Function(String id) statusToggled,
    required TResult Function(DateTime date) dateChanged,
  }) {
    return statusToggled(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult? Function(TodoEntity todo)? updated,
    TResult? Function(String id)? deleted,
    TResult? Function(String id)? statusToggled,
    TResult? Function(DateTime date)? dateChanged,
  }) {
    return statusToggled?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult Function(TodoEntity todo)? updated,
    TResult Function(String id)? deleted,
    TResult Function(String id)? statusToggled,
    TResult Function(DateTime date)? dateChanged,
    required TResult orElse(),
  }) {
    if (statusToggled != null) {
      return statusToggled(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TodoLoadRequested value) loadRequested,
    required TResult Function(TodoAdded value) added,
    required TResult Function(TodoUpdated value) updated,
    required TResult Function(TodoDeleted value) deleted,
    required TResult Function(TodoStatusToggled value) statusToggled,
    required TResult Function(TodoDateChanged value) dateChanged,
  }) {
    return statusToggled(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TodoLoadRequested value)? loadRequested,
    TResult? Function(TodoAdded value)? added,
    TResult? Function(TodoUpdated value)? updated,
    TResult? Function(TodoDeleted value)? deleted,
    TResult? Function(TodoStatusToggled value)? statusToggled,
    TResult? Function(TodoDateChanged value)? dateChanged,
  }) {
    return statusToggled?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TodoLoadRequested value)? loadRequested,
    TResult Function(TodoAdded value)? added,
    TResult Function(TodoUpdated value)? updated,
    TResult Function(TodoDeleted value)? deleted,
    TResult Function(TodoStatusToggled value)? statusToggled,
    TResult Function(TodoDateChanged value)? dateChanged,
    required TResult orElse(),
  }) {
    if (statusToggled != null) {
      return statusToggled(this);
    }
    return orElse();
  }
}

abstract class TodoStatusToggled implements TodoEvent {
  const factory TodoStatusToggled({required final String id}) =
      _$TodoStatusToggledImpl;

  String get id;

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TodoStatusToggledImplCopyWith<_$TodoStatusToggledImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TodoDateChangedImplCopyWith<$Res> {
  factory _$$TodoDateChangedImplCopyWith(
    _$TodoDateChangedImpl value,
    $Res Function(_$TodoDateChangedImpl) then,
  ) = __$$TodoDateChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DateTime date});
}

/// @nodoc
class __$$TodoDateChangedImplCopyWithImpl<$Res>
    extends _$TodoEventCopyWithImpl<$Res, _$TodoDateChangedImpl>
    implements _$$TodoDateChangedImplCopyWith<$Res> {
  __$$TodoDateChangedImplCopyWithImpl(
    _$TodoDateChangedImpl _value,
    $Res Function(_$TodoDateChangedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? date = null}) {
    return _then(
      _$TodoDateChangedImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

class _$TodoDateChangedImpl implements TodoDateChanged {
  const _$TodoDateChangedImpl({required this.date});

  @override
  final DateTime date;

  @override
  String toString() {
    return 'TodoEvent.dateChanged(date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TodoDateChangedImpl &&
            (identical(other.date, date) || other.date == date));
  }

  @override
  int get hashCode => Object.hash(runtimeType, date);

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TodoDateChangedImplCopyWith<_$TodoDateChangedImpl> get copyWith =>
      __$$TodoDateChangedImplCopyWithImpl<_$TodoDateChangedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )
    added,
    required TResult Function(TodoEntity todo) updated,
    required TResult Function(String id) deleted,
    required TResult Function(String id) statusToggled,
    required TResult Function(DateTime date) dateChanged,
  }) {
    return dateChanged(date);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult? Function(TodoEntity todo)? updated,
    TResult? Function(String id)? deleted,
    TResult? Function(String id)? statusToggled,
    TResult? Function(DateTime date)? dateChanged,
  }) {
    return dateChanged?.call(date);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(
      String title,
      String? description,
      TodoPriority priority,
      DateTime? dueDate,
    )?
    added,
    TResult Function(TodoEntity todo)? updated,
    TResult Function(String id)? deleted,
    TResult Function(String id)? statusToggled,
    TResult Function(DateTime date)? dateChanged,
    required TResult orElse(),
  }) {
    if (dateChanged != null) {
      return dateChanged(date);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TodoLoadRequested value) loadRequested,
    required TResult Function(TodoAdded value) added,
    required TResult Function(TodoUpdated value) updated,
    required TResult Function(TodoDeleted value) deleted,
    required TResult Function(TodoStatusToggled value) statusToggled,
    required TResult Function(TodoDateChanged value) dateChanged,
  }) {
    return dateChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TodoLoadRequested value)? loadRequested,
    TResult? Function(TodoAdded value)? added,
    TResult? Function(TodoUpdated value)? updated,
    TResult? Function(TodoDeleted value)? deleted,
    TResult? Function(TodoStatusToggled value)? statusToggled,
    TResult? Function(TodoDateChanged value)? dateChanged,
  }) {
    return dateChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TodoLoadRequested value)? loadRequested,
    TResult Function(TodoAdded value)? added,
    TResult Function(TodoUpdated value)? updated,
    TResult Function(TodoDeleted value)? deleted,
    TResult Function(TodoStatusToggled value)? statusToggled,
    TResult Function(TodoDateChanged value)? dateChanged,
    required TResult orElse(),
  }) {
    if (dateChanged != null) {
      return dateChanged(this);
    }
    return orElse();
  }
}

abstract class TodoDateChanged implements TodoEvent {
  const factory TodoDateChanged({required final DateTime date}) =
      _$TodoDateChangedImpl;

  DateTime get date;

  /// Create a copy of TodoEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TodoDateChangedImplCopyWith<_$TodoDateChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
