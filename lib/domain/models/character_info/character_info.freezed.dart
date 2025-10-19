// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
CharacterInfo _$CharacterInfoFromJson(Map<String, dynamic> json) {
  return _CharacterBasic.fromJson(json);
}

/// @nodoc
mixin _$CharacterInfo implements DiagnosticableTreeMixin {
  int get count;
  int get pages;
  String get next;
  String get prev;

  /// Create a copy of CharacterInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CharacterInfoCopyWith<CharacterInfo> get copyWith =>
      _$CharacterInfoCopyWithImpl<CharacterInfo>(
          this as CharacterInfo, _$identity);

  /// Serializes this CharacterInfo to a JSON map.
  Map<String, dynamic> toJson();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(DiagnosticsProperty('type', 'CharacterInfo'))
      ..add(DiagnosticsProperty('count', count))
      ..add(DiagnosticsProperty('pages', pages))
      ..add(DiagnosticsProperty('next', next))
      ..add(DiagnosticsProperty('prev', prev));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CharacterInfo &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.pages, pages) || other.pages == pages) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.prev, prev) || other.prev == prev));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, pages, next, prev);

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CharacterInfo(count: $count, pages: $pages, next: $next, prev: $prev)';
  }
}

/// @nodoc
abstract mixin class $CharacterInfoCopyWith<$Res> {
  factory $CharacterInfoCopyWith(
          CharacterInfo value, $Res Function(CharacterInfo) _then) =
      _$CharacterInfoCopyWithImpl;
  @useResult
  $Res call({int count, int pages, String next, String prev});
}

/// @nodoc
class _$CharacterInfoCopyWithImpl<$Res>
    implements $CharacterInfoCopyWith<$Res> {
  _$CharacterInfoCopyWithImpl(this._self, this._then);

  final CharacterInfo _self;
  final $Res Function(CharacterInfo) _then;

  /// Create a copy of CharacterInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? pages = null,
    Object? next = null,
    Object? prev = null,
  }) {
    return _then(_self.copyWith(
      count: null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      pages: null == pages
          ? _self.pages
          : pages // ignore: cast_nullable_to_non_nullable
              as int,
      next: null == next
          ? _self.next
          : next // ignore: cast_nullable_to_non_nullable
              as String,
      prev: null == prev
          ? _self.prev
          : prev // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _CharacterBasic with DiagnosticableTreeMixin implements CharacterInfo {
  _CharacterBasic(
      {required this.count,
      required this.pages,
      required this.next,
      required this.prev});
  factory _CharacterBasic.fromJson(Map<String, dynamic> json) =>
      _$CharacterBasicFromJson(json);

  @override
  final int count;
  @override
  final int pages;
  @override
  final String next;
  @override
  final String prev;

  /// Create a copy of CharacterInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CharacterBasicCopyWith<_CharacterBasic> get copyWith =>
      __$CharacterBasicCopyWithImpl<_CharacterBasic>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CharacterBasicToJson(
      this,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(DiagnosticsProperty('type', 'CharacterInfo'))
      ..add(DiagnosticsProperty('count', count))
      ..add(DiagnosticsProperty('pages', pages))
      ..add(DiagnosticsProperty('next', next))
      ..add(DiagnosticsProperty('prev', prev));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CharacterBasic &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.pages, pages) || other.pages == pages) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.prev, prev) || other.prev == prev));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, pages, next, prev);

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CharacterInfo(count: $count, pages: $pages, next: $next, prev: $prev)';
  }
}

/// @nodoc
abstract mixin class _$CharacterBasicCopyWith<$Res>
    implements $CharacterInfoCopyWith<$Res> {
  factory _$CharacterBasicCopyWith(
          _CharacterBasic value, $Res Function(_CharacterBasic) _then) =
      __$CharacterBasicCopyWithImpl;
  @override
  @useResult
  $Res call({int count, int pages, String next, String prev});
}

/// @nodoc
class __$CharacterBasicCopyWithImpl<$Res>
    implements _$CharacterBasicCopyWith<$Res> {
  __$CharacterBasicCopyWithImpl(this._self, this._then);

  final _CharacterBasic _self;
  final $Res Function(_CharacterBasic) _then;

  /// Create a copy of CharacterInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? count = null,
    Object? pages = null,
    Object? next = null,
    Object? prev = null,
  }) {
    return _then(_CharacterBasic(
      count: null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      pages: null == pages
          ? _self.pages
          : pages // ignore: cast_nullable_to_non_nullable
              as int,
      next: null == next
          ? _self.next
          : next // ignore: cast_nullable_to_non_nullable
              as String,
      prev: null == prev
          ? _self.prev
          : prev // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
