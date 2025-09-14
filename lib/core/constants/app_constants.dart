class AppConstants {
  static const Duration requestTimeout = Duration(seconds: 30);
  static const String baseUrl = 'https://api.wordnik.com/v4/words.json/';
  static const String randomWordEndpoint = 'randomWord?hasDictionaryDef=false&minCorpusCount=0&maxCorpusCount=-1&minDictionaryCount=1&maxDictionaryCount=-1&minLength=5&maxLength=-1&api_key=a2a73e7b926c924fad7001ca3111acd55af2ffabf50eb4ae5';
  
  static const String appTitle = 'Random Word Generator';
  static const double buttonSpacing = 16.0;
  static const double defaultFontSize = 24.0;
}

abstract class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, {this.code});

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  const NetworkException(super.message, {super.code});
}

class ServerException extends AppException {
  const ServerException(super.message, {super.code});
}

class TimeoutException extends AppException {
  const TimeoutException() : super('Request timeout. Please try again.');
}
