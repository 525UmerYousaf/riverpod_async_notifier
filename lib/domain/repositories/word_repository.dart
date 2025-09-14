// lib/domain/repositories/word_repository.dart
import '../entities/word_entity.dart';

abstract class WordRepository {
  Future<WordEntity> getRandomWord();
}
