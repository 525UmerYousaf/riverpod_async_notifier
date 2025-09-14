// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(httpClient)
const httpClientProvider = HttpClientProvider._();

final class HttpClientProvider
    extends $FunctionalProvider<HttpClient, HttpClient, HttpClient>
    with $Provider<HttpClient> {
  const HttpClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'httpClientProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$httpClientHash();

  @$internal
  @override
  $ProviderElement<HttpClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HttpClient create(Ref ref) {
    return httpClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HttpClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HttpClient>(value),
    );
  }
}

String _$httpClientHash() => r'270fce6901a1cde4a7a9fd2b89711ed0997993c8';

@ProviderFor(wordRemoteDataSource)
const wordRemoteDataSourceProvider = WordRemoteDataSourceProvider._();

final class WordRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          WordRemoteDataSource,
          WordRemoteDataSource,
          WordRemoteDataSource
        >
    with $Provider<WordRemoteDataSource> {
  const WordRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wordRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wordRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<WordRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WordRemoteDataSource create(Ref ref) {
    return wordRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WordRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WordRemoteDataSource>(value),
    );
  }
}

String _$wordRemoteDataSourceHash() =>
    r'bed09528e0ec23e93e9974b86ef891cfac7475e8';

@ProviderFor(wordRepository)
const wordRepositoryProvider = WordRepositoryProvider._();

final class WordRepositoryProvider
    extends
        $FunctionalProvider<
          WordRepositoryImpl,
          WordRepositoryImpl,
          WordRepositoryImpl
        >
    with $Provider<WordRepositoryImpl> {
  const WordRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wordRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wordRepositoryHash();

  @$internal
  @override
  $ProviderElement<WordRepositoryImpl> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WordRepositoryImpl create(Ref ref) {
    return wordRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WordRepositoryImpl value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WordRepositoryImpl>(value),
    );
  }
}

String _$wordRepositoryHash() => r'902eaea1dbf54e5e042c7cd1747ac9ba26de0720';

@ProviderFor(getRandomWordUseCase)
const getRandomWordUseCaseProvider = GetRandomWordUseCaseProvider._();

final class GetRandomWordUseCaseProvider
    extends
        $FunctionalProvider<
          GetRandomWordUseCase,
          GetRandomWordUseCase,
          GetRandomWordUseCase
        >
    with $Provider<GetRandomWordUseCase> {
  const GetRandomWordUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getRandomWordUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getRandomWordUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetRandomWordUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetRandomWordUseCase create(Ref ref) {
    return getRandomWordUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetRandomWordUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetRandomWordUseCase>(value),
    );
  }
}

String _$getRandomWordUseCaseHash() =>
    r'99b2505537aad36388c4bedf0110382fa149559f';

@ProviderFor(WordController)
const wordControllerProvider = WordControllerProvider._();

final class WordControllerProvider
    extends $AsyncNotifierProvider<WordController, String> {
  const WordControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wordControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wordControllerHash();

  @$internal
  @override
  WordController create() => WordController();
}

String _$wordControllerHash() => r'5b6e428a08e876102e82b01bc07a275beb547bfe';

abstract class _$WordController extends $AsyncNotifier<String> {
  FutureOr<String> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<String>, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String>, String>,
              AsyncValue<String>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
