// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$characterRepositoryHash() =>
    r'77ff4e08a97e9f4b400d53ad1275a9922b1a7c2d';

/// See also [characterRepository].
@ProviderFor(characterRepository)
final characterRepositoryProvider =
    AutoDisposeProvider<CharacterRepository>.internal(
  characterRepository,
  name: r'characterRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$characterRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CharacterRepositoryRef = AutoDisposeProviderRef<CharacterRepository>;
String _$fetchCharListHash() => r'a69c9379f54965e98fe31ef83043805f824b4012';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [fetchCharList].
@ProviderFor(fetchCharList)
const fetchCharListProvider = FetchCharListFamily();

/// See also [fetchCharList].
class FetchCharListFamily extends Family<AsyncValue<CharacterResponse>> {
  /// See also [fetchCharList].
  const FetchCharListFamily();

  /// See also [fetchCharList].
  FetchCharListProvider call({
    required int page,
  }) {
    return FetchCharListProvider(
      page: page,
    );
  }

  @override
  FetchCharListProvider getProviderOverride(
    covariant FetchCharListProvider provider,
  ) {
    return call(
      page: provider.page,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'fetchCharListProvider';
}

/// See also [fetchCharList].
class FetchCharListProvider
    extends AutoDisposeFutureProvider<CharacterResponse> {
  /// See also [fetchCharList].
  FetchCharListProvider({
    required int page,
  }) : this._internal(
          (ref) => fetchCharList(
            ref as FetchCharListRef,
            page: page,
          ),
          from: fetchCharListProvider,
          name: r'fetchCharListProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$fetchCharListHash,
          dependencies: FetchCharListFamily._dependencies,
          allTransitiveDependencies:
              FetchCharListFamily._allTransitiveDependencies,
          page: page,
        );

  FetchCharListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.page,
  }) : super.internal();

  final int page;

  @override
  Override overrideWith(
    FutureOr<CharacterResponse> Function(FetchCharListRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchCharListProvider._internal(
        (ref) => create(ref as FetchCharListRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        page: page,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<CharacterResponse> createElement() {
    return _FetchCharListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchCharListProvider && other.page == page;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FetchCharListRef on AutoDisposeFutureProviderRef<CharacterResponse> {
  /// The parameter `page` of this provider.
  int get page;
}

class _FetchCharListProviderElement
    extends AutoDisposeFutureProviderElement<CharacterResponse>
    with FetchCharListRef {
  _FetchCharListProviderElement(super.provider);

  @override
  int get page => (origin as FetchCharListProvider).page;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
