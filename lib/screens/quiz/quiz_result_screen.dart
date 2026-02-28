import 'package:flutter/material.dart';
import '../../models/module_model.dart';
import '../../models/quiz_result_model.dart';
import '../../widgets/custom_button.dart';
import 'dart:math' as math;

class QuizResultScreen extends StatefulWidget {
  final QuizResultModel result;
  final ModuleModel module;

  const QuizResultScreen({
    super.key,
    required this.result,
    required this.module,
  });

  @override
  State<QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends State<QuizResultScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );

    _rotationAnimation = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _getResultMessage() {
    final percentage = widget.result.percentage;
    if (percentage >= 90) {
      return 'Excellent! 🎉';
    } else if (percentage >= 70) {
      return 'Très bien! 👏';
    } else if (percentage >= 50) {
      return 'Bien joué! 👍';
    } else {
      return 'Continuez vos efforts! 💪';
    }
  }

  String _getResultDescription() {
    final percentage = widget.result.percentage;
    if (percentage >= 90) {
      return 'Vous maîtrisez parfaitement ce module!';
    } else if (percentage >= 70) {
      return 'Vous avez une bonne compréhension du sujet.';
    } else if (percentage >= 50) {
      return 'Vous êtes sur la bonne voie, continuez à apprendre!';
    } else {
      return 'Relisez le cours et réessayez le quiz.';
    }
  }

  Color _getResultColor() {
    final percentage = widget.result.percentage;
    if (percentage >= 70) {
      return Colors.green;
    } else if (percentage >= 50) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxScore = widget.result.totalQuestions * 10;
    final percentage = widget.result.percentage;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(widget.module.color).withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).popUntil(
                        (route) => route.isFirst,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Résultat du Quiz',
                        style: Theme.of(context).textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // Score circulaire animé
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _scaleAnimation.value,
                            child: Transform.rotate(
                              angle: _rotationAnimation.value,
                              child: Container(
                                width: 200,
                                height: 200,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      _getResultColor(),
                                      _getResultColor().withOpacity(0.7),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: _getResultColor().withOpacity(0.3),
                                      blurRadius: 30,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${percentage.toStringAsFixed(0)}%',
                                        style: const TextStyle(
                                          fontSize: 48,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        '${widget.result.score}/$maxScore pts',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 40),

                      // Message de félicitations
                      Text(
                        _getResultMessage(),
                        style:
                            Theme.of(context).textTheme.displayLarge!.copyWith(
                                  fontSize: 32,
                                ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        _getResultDescription(),
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 40),

                      // Statistiques
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              _buildStatRow(
                                context,
                                icon: Icons.quiz_outlined,
                                label: 'Questions',
                                value: '${widget.result.totalQuestions}',
                              ),
                              const Divider(height: 24),
                              _buildStatRow(
                                context,
                                icon: Icons.check_circle_outline,
                                label: 'Score',
                                value: '${widget.result.score} pts',
                              ),
                              const Divider(height: 24),
                              _buildStatRow(
                                context,
                                icon: Icons.percent,
                                label: 'Réussite',
                                value: '${percentage.toStringAsFixed(1)}%',
                              ),
                              const Divider(height: 24),
                              _buildStatRow(
                                context,
                                icon: Icons.book_outlined,
                                label: 'Module',
                                value: widget.module.title,
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Boutons d'action
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                Navigator.of(context).popUntil(
                                  (route) => route.isFirst,
                                );
                              },
                              icon: const Icon(Icons.home),
                              label: const Text('Accueil'),
                              style: OutlinedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                side: BorderSide(
                                  color: Color(widget.module.color),
                                ),
                                foregroundColor: Color(widget.module.color),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: CustomButton(
                              text: 'Recommencer',
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              backgroundColor: Color(widget.module.color),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      // Encouragement
                      if (percentage < 70)
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.blue.shade200),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.lightbulb_outline,
                                color: Colors.blue,
                                size: 40,
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Conseil',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge!
                                          .copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.blue,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Relisez le contenu du module avant de réessayer le quiz.',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: Color(widget.module.color),
          size: 28,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: Color(widget.module.color),
              ),
        ),
      ],
    );
  }
}
