import 'package:flutter/material.dart';
import '../models/question_model.dart';

class MCQQuestionWidget extends StatelessWidget {
  final QuestionModel question;
  final List<int> selectedAnswers;
  final Function(int) onAnswerSelected;
  final bool showResults;

  const MCQQuestionWidget({
    super.key,
    required this.question,
    required this.selectedAnswers,
    required this.onAnswerSelected,
    this.showResults = false,
  });

  @override
  Widget build(BuildContext context) {
    final correctAnswers = (question.correctAnswer as List).cast<int>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          question.question,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          'Sélectionnez toutes les bonnes réponses',
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                fontStyle: FontStyle.italic,
                color: Colors.grey.shade600,
              ),
        ),
        const SizedBox(height: 20),
        ...question.options.asMap().entries.map((entry) {
          final index = entry.key;
          final option = entry.value;
          final isSelected = selectedAnswers.contains(index);
          final isCorrect = correctAnswers.contains(index);

          Color? backgroundColor;
          Color? borderColor;
          IconData? icon;

          if (showResults) {
            if (isCorrect) {
              backgroundColor = Colors.green.shade50;
              borderColor = Colors.green;
              icon = Icons.check_circle;
            } else if (isSelected && !isCorrect) {
              backgroundColor = Colors.red.shade50;
              borderColor = Colors.red;
              icon = Icons.cancel;
            }
          } else if (isSelected) {
            backgroundColor = Theme.of(context).primaryColor.withOpacity(0.1);
            borderColor = Theme.of(context).primaryColor;
          }

          return GestureDetector(
            onTap: showResults ? null : () => onAnswerSelected(index),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: backgroundColor ?? Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: borderColor ?? Colors.grey.shade300,
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: borderColor ?? Colors.grey.shade400,
                        width: 2,
                      ),
                      color: isSelected
                          ? (borderColor ?? Theme.of(context).primaryColor)
                          : Colors.white,
                    ),
                    child: isSelected
                        ? const Icon(
                            Icons.check,
                            size: 16,
                            color: Colors.white,
                          )
                        : null,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      option,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                    ),
                  ),
                  if (showResults && icon != null)
                    Icon(
                      icon,
                      color: borderColor,
                    ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}
