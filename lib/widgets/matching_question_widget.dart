import 'package:flutter/material.dart';
import '../models/question_model.dart';

class MatchingQuestionWidget extends StatelessWidget {
  final QuestionModel question;
  final Map<String, String> userMatches;
  final Function(String, String) onMatch;
  final bool showResults;

  const MatchingQuestionWidget({
    super.key,
    required this.question,
    required this.userMatches,
    required this.onMatch,
    this.showResults = false,
  });

  @override
  Widget build(BuildContext context) {
    final leftItems =
        question.options.take(question.options.length ~/ 2).toList();
    final rightItems =
        question.options.skip(question.options.length ~/ 2).toList();
    final correctMatches = question.matchingPairs ?? {};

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
          'Associez les éléments de gauche avec ceux de droite',
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                fontStyle: FontStyle.italic,
                color: Colors.grey.shade600,
              ),
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: leftItems.map((item) {
                  final isMatched = userMatches.containsKey(item);
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isMatched
                          ? Theme.of(context).primaryColor.withOpacity(0.1)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isMatched
                            ? Theme.of(context).primaryColor
                            : Colors.grey.shade300,
                        width: 2,
                      ),
                    ),
                    child: Text(
                      item,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                children: rightItems.map((item) {
                  final matchedTo = userMatches.entries
                      .firstWhere(
                        (e) => e.value == item,
                        orElse: () => const MapEntry('', ''),
                      )
                      .key;
                  final isMatched = matchedTo.isNotEmpty;

                  bool? isCorrect;
                  if (showResults && isMatched) {
                    isCorrect = correctMatches[matchedTo] == item;
                  }

                  Color? backgroundColor;
                  Color? borderColor;

                  if (showResults && isMatched) {
                    if (isCorrect == true) {
                      backgroundColor = Colors.green.shade50;
                      borderColor = Colors.green;
                    } else {
                      backgroundColor = Colors.red.shade50;
                      borderColor = Colors.red;
                    }
                  } else if (isMatched) {
                    backgroundColor =
                        Theme.of(context).primaryColor.withOpacity(0.1);
                    borderColor = Theme.of(context).primaryColor;
                  }

                  return GestureDetector(
                    onTap: showResults
                        ? null
                        : () {
                            if (leftItems.isNotEmpty) {
                              onMatch(
                                  leftItems[rightItems.indexOf(item)], item);
                            }
                          },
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
                      child: Text(
                        item,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
