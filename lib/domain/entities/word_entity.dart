// lib/domain/entities/word_entity.dart
class WordEntity {
  final String value;
  final DateTime fetchedAt;

  const WordEntity({required this.value, required this.fetchedAt});

  bool get isEmpty => value.isEmpty;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WordEntity && other.value == value;
  }

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'WordEntity(value: $value, fetchedAt: $fetchedAt)';
}
