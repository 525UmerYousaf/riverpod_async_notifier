// lib/data/repositories/word_repository_impl.dart
import '../../domain/entities/word_entity.dart';
import '../../domain/repositories/word_repository.dart';
import '../datasources/word_remote_datasource.dart';

class WordRepositoryImpl implements WordRepository {
  final WordRemoteDataSource remoteDataSource;

  const WordRepositoryImpl(this.remoteDataSource);

  @override
  Future<WordEntity> getRandomWord() async {
    return await remoteDataSource.getRandomWord();
  }
}
