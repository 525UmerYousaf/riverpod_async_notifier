// lib/presentation/controllers/word_controller.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/network/http_client.dart';
import '../../data/datasources/word_remote_datasource.dart';
import '../../data/repositories/word_repository_impl.dart';
import '../../domain/usecases/get_random_word_usecase.dart';

part 'word_controller.g.dart';

// Providers
@riverpod
HttpClient httpClient(Ref ref) {
  final client = HttpClient();
  ref.onDispose(() => client.dispose());
  return client;
}

@riverpod
WordRemoteDataSource wordRemoteDataSource(Ref ref) {
  final httpClient = ref.read(httpClientProvider);
  return WordRemoteDataSourceImpl(httpClient);
}

@riverpod
WordRepositoryImpl wordRepository(Ref ref) {
  final remoteDataSource = ref.read(wordRemoteDataSourceProvider);
  return WordRepositoryImpl(remoteDataSource);
}

@riverpod
GetRandomWordUseCase getRandomWordUseCase(Ref ref) {
  final repository = ref.read(wordRepositoryProvider);
  return GetRandomWordUseCase(repository);
}

// Main Controller
@riverpod
class WordController extends _$WordController {
  @override
  FutureOr<String> build() async {
    return await _getRandomWord();
  }

  Future<String> _getRandomWord() async {
    final useCase = ref.read(getRandomWordUseCaseProvider);
    final wordEntity = await useCase();
    return wordEntity.value;
  }

  void clearWord() {
    state = const AsyncValue.data('');
  }

  Future<void> fetchNewWord() async {
    state = const AsyncValue.loading();

    try {
      final newWord = await _getRandomWord();
      state = AsyncValue.data(newWord);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();

    try {
      final newWord = await _getRandomWord();
      state = AsyncValue.data(newWord);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
