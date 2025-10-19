// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CharacterResponse implements DiagnosticableTreeMixin {
  List<Character> get results;
  Map<String, dynamic> get info;
  List<String> get errors;

  /// Create a copy of CharacterResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CharacterResponseCopyWith<CharacterResponse> get copyWith =>
      _$CharacterResponseCopyWithImpl<CharacterResponse>(
          this as CharacterResponse, _$identity);

  /// Serializes this CharacterResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(DiagnosticsProperty('type', 'CharacterResponse'))
      ..add(DiagnosticsProperty('results', results))
      ..add(DiagnosticsProperty('info', info))
      ..add(DiagnosticsProperty('errors', errors));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CharacterResponse &&
            const DeepCollectionEquality().equals(other.results, results) &&
            const DeepCollectionEquality().equals(other.info, info) &&
            const DeepCollectionEquality().equals(other.errors, errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(results),
      const DeepCollectionEquality().hash(info),
      const DeepCollectionEquality().hash(errors));

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CharacterResponse(results: $results, info: $info, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class $CharacterResponseCopyWith<$Res> {
  factory $CharacterResponseCopyWith(
          CharacterResponse value, $Res Function(CharacterResponse) _then) =
      _$CharacterResponseCopyWithImpl;
  @useResult
  $Res call(
      {List<Character> results,
      Map<String, dynamic> info,
      List<String> errors});
}

/// @nodoc
class _$CharacterResponseCopyWithImpl<$Res>
    implements $CharacterResponseCopyWith<$Res> {
  _$CharacterResponseCopyWithImpl(this._self, this._then);

  final CharacterResponse _self;
  final $Res Function(CharacterResponse) _then;

  /// Create a copy of CharacterResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? results = null,
    Object? info = null,
    Object? errors = null,
  }) {
    return _then(_self.copyWith(
      results: null == results
          ? _self.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<Character>,
      info: null == info
          ? _self.info
          : info // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      errors: null == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _CharacterResponse
    with DiagnosticableTreeMixin
    implements CharacterResponse {
  _CharacterResponse(
      {required final List<Character> results,
      required final Map<String, dynamic> info,
      final List<String> errors = const []})
      : _results = results,
        _info = info,
        _errors = errors;
  factory _CharacterResponse.fromJson(Map<String, dynamic> json) =>
      _$CharacterResponseFromJson(json);

  final List<Character> _results;
  @override
  List<Character> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  final Map<String, dynamic> _info;
  @override
  Map<String, dynamic> get info {
    if (_info is EqualUnmodifiableMapView) return _info;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_info);
  }

  final List<String> _errors;
  @override
  @JsonKey()
  List<String> get errors {
    if (_errors is EqualUnmodifiableListView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_errors);
  }

  /// Create a copy of CharacterResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CharacterResponseCopyWith<_CharacterResponse> get copyWith =>
      __$CharacterResponseCopyWithImpl<_CharacterResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CharacterResponseToJson(
      this,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(DiagnosticsProperty('type', 'CharacterResponse'))
      ..add(DiagnosticsProperty('results', results))
      ..add(DiagnosticsProperty('info', info))
      ..add(DiagnosticsProperty('errors', errors));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CharacterResponse &&
            const DeepCollectionEquality().equals(other._results, _results) &&
            const DeepCollectionEquality().equals(other._info, _info) &&
            const DeepCollectionEquality().equals(other._errors, _errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_results),
      const DeepCollectionEquality().hash(_info),
      const DeepCollectionEquality().hash(_errors));

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CharacterResponse(results: $results, info: $info, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class _$CharacterResponseCopyWith<$Res>
    implements $CharacterResponseCopyWith<$Res> {
  factory _$CharacterResponseCopyWith(
          _CharacterResponse value, $Res Function(_CharacterResponse) _then) =
      __$CharacterResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<Character> results,
      Map<String, dynamic> info,
      List<String> errors});
}

/// @nodoc
class __$CharacterResponseCopyWithImpl<$Res>
    implements _$CharacterResponseCopyWith<$Res> {
  __$CharacterResponseCopyWithImpl(this._self, this._then);

  final _CharacterResponse _self;
  final $Res Function(_CharacterResponse) _then;

  /// Create a copy of CharacterResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? results = null,
    Object? info = null,
    Object? errors = null,
  }) {
    return _then(_CharacterResponse(
      results: null == results
          ? _self._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<Character>,
      info: null == info
          ? _self._info
          : info // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      errors: null == errors
          ? _self._errors
          : errors // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

// dart format on
