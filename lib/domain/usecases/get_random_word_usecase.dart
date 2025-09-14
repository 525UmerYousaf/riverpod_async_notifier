// lib/domain/usecases/get_random_word_usecase.dart
import '../entities/word_entity.dart';
import '../repositories/word_repository.dart';

class GetRandomWordUseCase {
  final WordRepository repository;

  const GetRandomWordUseCase(this.repository);

  Future<WordEntity> call() async {
    return await repository.getRandomWord();
  }
}
