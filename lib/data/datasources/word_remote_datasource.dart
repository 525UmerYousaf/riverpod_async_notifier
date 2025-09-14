// lib/data/datasources/word_remote_datasource.dart
import '../../core/network/http_client.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/word_entity.dart';

abstract class WordRemoteDataSource {
  Future<WordEntity> getRandomWord();
}

class WordRemoteDataSourceImpl implements WordRemoteDataSource {
  final HttpClient httpClient;

  const WordRemoteDataSourceImpl(this.httpClient);

  @override
  Future<WordEntity> getRandomWord() async {
    final url = '${AppConstants.baseUrl}${AppConstants.randomWordEndpoint}';
    final response = await httpClient.get(url);

    if (response.containsKey('word')) {
      final wordValue = response['word'] as String;
      return WordEntity(value: wordValue, fetchedAt: DateTime.now());
    }

    throw const ServerException('Invalid response format');
  }
}
