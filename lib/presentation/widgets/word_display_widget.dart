// lib/presentation/widgets/word_display_widget.dart
import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';

class WordDisplayWidget extends StatelessWidget {
  final String word;

  const WordDisplayWidget({super.key, required this.word});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2), width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.auto_awesome, size: 32, color: Colors.white70),
          const SizedBox(height: 16),
          Text(
            word.isEmpty ? 'No word to display' : word.toUpperCase(),
            style: const TextStyle(
              fontSize: AppConstants.defaultFontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 2,
            ),
            textAlign: TextAlign.center,
          ),
          if (word.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Random Word',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withValues(alpha: 0.7),
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
