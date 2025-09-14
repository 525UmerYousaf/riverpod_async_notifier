// lib/presentation/screens/word_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/word_controller.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/word_display_widget.dart';
import '../../core/constants/app_constants.dart';

class WordScreen extends ConsumerWidget {
  const WordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wordState = ref.watch(wordControllerProvider);

    return Scaffold(
      backgroundColor: Colors.grey.shade800,
      appBar: AppBar(
        title: const Text(
          'Riverpod AsyncNotifier Demo',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.grey.shade900,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildStateWidget(wordState, ref),
                const SizedBox(height: 40),
                _buildInstructionText(),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: _buildFloatingActionButtons(ref, wordState),
    );
  }

  Widget _buildStateWidget(AsyncValue<String> state, WidgetRef ref) {
    return state.when(
      data: (word) => WordDisplayWidget(word: word),
      loading: () => const LoadingWidget(message: 'Fetching random word...'),
      error: (error, stackTrace) => AppErrorWidget(
        error: error,
        onRetry: () => ref.read(wordControllerProvider.notifier).refresh(),
      ),
    );
  }

  Widget _buildInstructionText() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.withValues(alpha: 0.3), width: 1),
      ),
      child: Text(
        'Tap "Get Word" to fetch a random word from the API\n'
        'Tap "Clear" to remove the current word',
        style: TextStyle(
          fontSize: 14,
          color: Colors.white.withValues(alpha: 0.8),
          height: 1.5,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildFloatingActionButtons(WidgetRef ref, AsyncValue<String> state) {
    final isLoading = state.isLoading;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton.extended(
          heroTag: 'clear',
          onPressed: isLoading
              ? null
              : () => ref.read(wordControllerProvider.notifier).clearWord(),
          backgroundColor: isLoading ? Colors.grey : Colors.red,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.clear),
          label: const Text('Clear'),
        ),
        const SizedBox(width: AppConstants.buttonSpacing),
        FloatingActionButton.extended(
          heroTag: 'get',
          onPressed: isLoading
              ? null
              : () => ref.read(wordControllerProvider.notifier).fetchNewWord(),
          backgroundColor: isLoading ? Colors.grey : Colors.blue,
          foregroundColor: Colors.white,
          icon: isLoading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.refresh),
          label: Text(isLoading ? 'Loading...' : 'Get Word'),
        ),
      ],
    );
  }
}
