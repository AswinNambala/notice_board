// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticeFeedback {
  int get id;
  NoticeFeedbackKind get kind;
  String? get noticeId;

  /// Create a copy of NoticeFeedback
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NoticeFeedbackCopyWith<NoticeFeedback> get copyWith => _$NoticeFeedbackCopyWithImpl<NoticeFeedback>(this as NoticeFeedback, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as NoticeFeedback;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NoticeFeedback &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.kind, _this.kind) || other.kind == _this.kind) &&
            (identical(other.noticeId, _this.noticeId) || other.noticeId == _this.noticeId));
  }

  @override
  int get hashCode {
    final _this = this as NoticeFeedback;
    return Object.hash(runtimeType, _this.id, _this.kind, _this.noticeId);
  }

  @override
  String toString() {
    final _this = this as NoticeFeedback;
    return 'NoticeFeedback(id: ${_this.id}, kind: ${_this.kind}, noticeId: ${_this.noticeId})';
  }
}

/// @nodoc
abstract mixin class $NoticeFeedbackCopyWith<$Res> {
  factory $NoticeFeedbackCopyWith(NoticeFeedback value, $Res Function(NoticeFeedback) _then) = _$NoticeFeedbackCopyWithImpl;
  @useResult
  $Res call({int id, NoticeFeedbackKind kind, String? noticeId});
}

/// @nodoc
class _$NoticeFeedbackCopyWithImpl<$Res> implements $NoticeFeedbackCopyWith<$Res> {
  _$NoticeFeedbackCopyWithImpl(this._self, this._then);

  final NoticeFeedback _self;
  final $Res Function(NoticeFeedback) _then;

  /// Create a copy of NoticeFeedback
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? kind = null, Object? noticeId = freezed}) {
    return _then(
      NoticeFeedback(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as NoticeFeedbackKind,
        noticeId: freezed == noticeId
            ? _self.noticeId
            : noticeId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [NoticeFeedback].
extension NoticeFeedbackPatterns on NoticeFeedback {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(TResult Function(_NoticeFeedback value)? $default, {required TResult orElse()}) {
    final _that = this;
    switch (_that) {
      case _NoticeFeedback() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(TResult Function(_NoticeFeedback value) $default) {
    final _that = this;
    switch (_that) {
      case _NoticeFeedback():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(TResult? Function(_NoticeFeedback value)? $default) {
    final _that = this;
    switch (_that) {
      case _NoticeFeedback() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(TResult Function(int id, NoticeFeedbackKind kind, String? noticeId)? $default, {required TResult orElse()}) {
    final _that = this;
    switch (_that) {
      case _NoticeFeedback() when $default != null:
        return $default(_that.id, _that.kind, _that.noticeId);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(TResult Function(int id, NoticeFeedbackKind kind, String? noticeId) $default) {
    final _that = this;
    switch (_that) {
      case _NoticeFeedback():
        return $default(_that.id, _that.kind, _that.noticeId);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(TResult? Function(int id, NoticeFeedbackKind kind, String? noticeId)? $default) {
    final _that = this;
    switch (_that) {
      case _NoticeFeedback() when $default != null:
        return $default(_that.id, _that.kind, _that.noticeId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _NoticeFeedback implements NoticeFeedback {
  const _NoticeFeedback({required this.id, required this.kind, this.noticeId});

  @override
  final int id;
  @override
  final NoticeFeedbackKind kind;
  @override
  final String? noticeId;

  /// Create a copy of NoticeFeedback
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NoticeFeedbackCopyWith<_NoticeFeedback> get copyWith => __$NoticeFeedbackCopyWithImpl<_NoticeFeedback>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NoticeFeedback &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.noticeId, noticeId) || other.noticeId == noticeId));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, kind, noticeId);
  }

  @override
  String toString() {
    return 'NoticeFeedback(id: $id, kind: $kind, noticeId: $noticeId)';
  }
}

/// @nodoc
abstract mixin class _$NoticeFeedbackCopyWith<$Res> implements $NoticeFeedbackCopyWith<$Res> {
  factory _$NoticeFeedbackCopyWith(_NoticeFeedback value, $Res Function(_NoticeFeedback) _then) = __$NoticeFeedbackCopyWithImpl;
  @override
  @useResult
  $Res call({int id, NoticeFeedbackKind kind, String? noticeId});
}

/// @nodoc
class __$NoticeFeedbackCopyWithImpl<$Res> implements _$NoticeFeedbackCopyWith<$Res> {
  __$NoticeFeedbackCopyWithImpl(this._self, this._then);

  final _NoticeFeedback _self;
  final $Res Function(_NoticeFeedback) _then;

  /// Create a copy of NoticeFeedback
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? id = null, Object? kind = null, Object? noticeId = freezed}) {
    return _then(
      _NoticeFeedback(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as NoticeFeedbackKind,
        noticeId: freezed == noticeId
            ? _self.noticeId
            : noticeId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$NoticesState {
  List<Notice> get notices;
  NoticeFilter get selectedFilter;
  String? get expandedNoticeId;
  Set<String> get inFlightNoticeIds;
  bool get isMarkingAllRead;
  NoticeFeedback? get feedback;

  /// Create a copy of NoticesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NoticesStateCopyWith<NoticesState> get copyWith => _$NoticesStateCopyWithImpl<NoticesState>(this as NoticesState, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as NoticesState;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NoticesState &&
            const DeepCollectionEquality().equals(other.notices, _this.notices) &&
            (identical(other.selectedFilter, _this.selectedFilter) || other.selectedFilter == _this.selectedFilter) &&
            (identical(other.expandedNoticeId, _this.expandedNoticeId) || other.expandedNoticeId == _this.expandedNoticeId) &&
            const DeepCollectionEquality().equals(other.inFlightNoticeIds, _this.inFlightNoticeIds) &&
            (identical(other.isMarkingAllRead, _this.isMarkingAllRead) || other.isMarkingAllRead == _this.isMarkingAllRead) &&
            (identical(other.feedback, _this.feedback) || other.feedback == _this.feedback));
  }

  @override
  int get hashCode {
    final _this = this as NoticesState;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.notices),
      _this.selectedFilter,
      _this.expandedNoticeId,
      const DeepCollectionEquality().hash(_this.inFlightNoticeIds),
      _this.isMarkingAllRead,
      _this.feedback,
    );
  }

  @override
  String toString() {
    final _this = this as NoticesState;
    return 'NoticesState(notices: ${_this.notices}, selectedFilter: ${_this.selectedFilter}, expandedNoticeId: ${_this.expandedNoticeId}, inFlightNoticeIds: ${_this.inFlightNoticeIds}, isMarkingAllRead: ${_this.isMarkingAllRead}, feedback: ${_this.feedback})';
  }
}

/// @nodoc
abstract mixin class $NoticesStateCopyWith<$Res> {
  factory $NoticesStateCopyWith(NoticesState value, $Res Function(NoticesState) _then) = _$NoticesStateCopyWithImpl;
  @useResult
  $Res call({
    List<Notice> notices,
    NoticeFilter selectedFilter,
    String? expandedNoticeId,
    Set<String> inFlightNoticeIds,
    bool isMarkingAllRead,
    NoticeFeedback? feedback,
  });

  $NoticeFeedbackCopyWith<$Res>? get feedback;
}

/// @nodoc
class _$NoticesStateCopyWithImpl<$Res> implements $NoticesStateCopyWith<$Res> {
  _$NoticesStateCopyWithImpl(this._self, this._then);

  final NoticesState _self;
  final $Res Function(NoticesState) _then;

  /// Create a copy of NoticesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notices = null,
    Object? selectedFilter = null,
    Object? expandedNoticeId = freezed,
    Object? inFlightNoticeIds = null,
    Object? isMarkingAllRead = null,
    Object? feedback = freezed,
  }) {
    return _then(
      NoticesState(
        notices: null == notices
            ? _self.notices
            : notices // ignore: cast_nullable_to_non_nullable
                  as List<Notice>,
        selectedFilter: null == selectedFilter
            ? _self.selectedFilter
            : selectedFilter // ignore: cast_nullable_to_non_nullable
                  as NoticeFilter,
        expandedNoticeId: freezed == expandedNoticeId
            ? _self.expandedNoticeId
            : expandedNoticeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        inFlightNoticeIds: null == inFlightNoticeIds
            ? _self.inFlightNoticeIds
            : inFlightNoticeIds // ignore: cast_nullable_to_non_nullable
                  as Set<String>,
        isMarkingAllRead: null == isMarkingAllRead
            ? _self.isMarkingAllRead
            : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
                  as bool,
        feedback: freezed == feedback
            ? _self.feedback
            : feedback // ignore: cast_nullable_to_non_nullable
                  as NoticeFeedback?,
      ),
    );
  }

  /// Create a copy of NoticesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NoticeFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
      return null;
    }

    return $NoticeFeedbackCopyWith<$Res>(_self.feedback!, (value) {
      return _then(_self.copyWith(feedback: value));
    });
  }
}

/// Adds pattern-matching-related methods to [NoticesState].
extension NoticesStatePatterns on NoticesState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(TResult Function(_NoticesState value)? $default, {required TResult orElse()}) {
    final _that = this;
    switch (_that) {
      case _NoticesState() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(TResult Function(_NoticesState value) $default) {
    final _that = this;
    switch (_that) {
      case _NoticesState():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(TResult? Function(_NoticesState value)? $default) {
    final _that = this;
    switch (_that) {
      case _NoticesState() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      List<Notice> notices,
      NoticeFilter selectedFilter,
      String? expandedNoticeId,
      Set<String> inFlightNoticeIds,
      bool isMarkingAllRead,
      NoticeFeedback? feedback,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NoticesState() when $default != null:
        return $default(_that.notices, _that.selectedFilter, _that.expandedNoticeId, _that.inFlightNoticeIds, _that.isMarkingAllRead, _that.feedback);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      List<Notice> notices,
      NoticeFilter selectedFilter,
      String? expandedNoticeId,
      Set<String> inFlightNoticeIds,
      bool isMarkingAllRead,
      NoticeFeedback? feedback,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NoticesState():
        return $default(_that.notices, _that.selectedFilter, _that.expandedNoticeId, _that.inFlightNoticeIds, _that.isMarkingAllRead, _that.feedback);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      List<Notice> notices,
      NoticeFilter selectedFilter,
      String? expandedNoticeId,
      Set<String> inFlightNoticeIds,
      bool isMarkingAllRead,
      NoticeFeedback? feedback,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NoticesState() when $default != null:
        return $default(_that.notices, _that.selectedFilter, _that.expandedNoticeId, _that.inFlightNoticeIds, _that.isMarkingAllRead, _that.feedback);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _NoticesState extends NoticesState {
  const _NoticesState({
    required List<Notice> notices,
    this.selectedFilter = NoticeFilter.all,
    this.expandedNoticeId,
    Set<String> inFlightNoticeIds = const <String>{},
    this.isMarkingAllRead = false,
    this.feedback,
  }) : _notices = notices,
       _inFlightNoticeIds = inFlightNoticeIds,
       super._();

  final List<Notice> _notices;
  @override
  List<Notice> get notices {
    if (_notices is EqualUnmodifiableListView) return _notices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notices);
  }

  @override
  @JsonKey()
  final NoticeFilter selectedFilter;
  @override
  final String? expandedNoticeId;
  final Set<String> _inFlightNoticeIds;
  @override
  @JsonKey()
  Set<String> get inFlightNoticeIds {
    if (_inFlightNoticeIds is EqualUnmodifiableSetView) return _inFlightNoticeIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_inFlightNoticeIds);
  }

  @override
  @JsonKey()
  final bool isMarkingAllRead;
  @override
  final NoticeFeedback? feedback;

  /// Create a copy of NoticesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NoticesStateCopyWith<_NoticesState> get copyWith => __$NoticesStateCopyWithImpl<_NoticesState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NoticesState &&
            const DeepCollectionEquality().equals(other.notices, _notices) &&
            (identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter) &&
            (identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId) &&
            const DeepCollectionEquality().equals(other.inFlightNoticeIds, _inFlightNoticeIds) &&
            (identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead) &&
            (identical(other.feedback, feedback) || other.feedback == feedback));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_notices),
      selectedFilter,
      expandedNoticeId,
      const DeepCollectionEquality().hash(_inFlightNoticeIds),
      isMarkingAllRead,
      feedback,
    );
  }

  @override
  String toString() {
    return 'NoticesState(notices: $notices, selectedFilter: $selectedFilter, expandedNoticeId: $expandedNoticeId, inFlightNoticeIds: $inFlightNoticeIds, isMarkingAllRead: $isMarkingAllRead, feedback: $feedback)';
  }
}

/// @nodoc
abstract mixin class _$NoticesStateCopyWith<$Res> implements $NoticesStateCopyWith<$Res> {
  factory _$NoticesStateCopyWith(_NoticesState value, $Res Function(_NoticesState) _then) = __$NoticesStateCopyWithImpl;
  @override
  @useResult
  $Res call({
    List<Notice> notices,
    NoticeFilter selectedFilter,
    String? expandedNoticeId,
    Set<String> inFlightNoticeIds,
    bool isMarkingAllRead,
    NoticeFeedback? feedback,
  });

  @override
  $NoticeFeedbackCopyWith<$Res>? get feedback;
}

/// @nodoc
class __$NoticesStateCopyWithImpl<$Res> implements _$NoticesStateCopyWith<$Res> {
  __$NoticesStateCopyWithImpl(this._self, this._then);

  final _NoticesState _self;
  final $Res Function(_NoticesState) _then;

  /// Create a copy of NoticesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? notices = null,
    Object? selectedFilter = null,
    Object? expandedNoticeId = freezed,
    Object? inFlightNoticeIds = null,
    Object? isMarkingAllRead = null,
    Object? feedback = freezed,
  }) {
    return _then(
      _NoticesState(
        notices: null == notices
            ? _self._notices
            : notices // ignore: cast_nullable_to_non_nullable
                  as List<Notice>,
        selectedFilter: null == selectedFilter
            ? _self.selectedFilter
            : selectedFilter // ignore: cast_nullable_to_non_nullable
                  as NoticeFilter,
        expandedNoticeId: freezed == expandedNoticeId
            ? _self.expandedNoticeId
            : expandedNoticeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        inFlightNoticeIds: null == inFlightNoticeIds
            ? _self._inFlightNoticeIds
            : inFlightNoticeIds // ignore: cast_nullable_to_non_nullable
                  as Set<String>,
        isMarkingAllRead: null == isMarkingAllRead
            ? _self.isMarkingAllRead
            : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
                  as bool,
        feedback: freezed == feedback
            ? _self.feedback
            : feedback // ignore: cast_nullable_to_non_nullable
                  as NoticeFeedback?,
      ),
    );
  }

  /// Create a copy of NoticesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NoticeFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
      return null;
    }

    return $NoticeFeedbackCopyWith<$Res>(_self.feedback!, (value) {
      return _then(_self.copyWith(feedback: value));
    });
  }
}
