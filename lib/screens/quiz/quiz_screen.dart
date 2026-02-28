import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/module_model.dart';
import '../../models/question_model.dart';
import '../../models/quiz_result_model.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../widgets/qcm_question_widget.dart';
import '../../widgets/radio_question_widget.dart';
import '../../widgets/matching_question_widget.dart';
import '../../widgets/custom_button.dart';
import 'quiz_result_screen.dart';

class QuizScreen extends StatefulWidget {
  final ModuleModel module;

  const QuizScreen({
    super.key,
    required this.module,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  final PageController _pageController = PageController();

  List<QuestionModel> _questions = [];
  Map<int, dynamic> _userAnswers = {};
  int _currentQuestionIndex = 0;
  bool _isLoading = true;
  bool _showResults = false;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadQuestions() async {
    setState(() => _isLoading = true);

    List<QuestionModel> questions =
        await _firestoreService.getQuestionsByModule(
      widget.module.id,
    );

    // Si aucune question n'existe dans Firestore, créer des questions d'exemple
    if (questions.isEmpty) {
      questions = _createSampleQuestions();
    }

    setState(() {
      _questions = questions;
      _isLoading = false;
    });
  }

  List<QuestionModel> _createSampleQuestions() {
    switch (widget.module.id) {
      case 'environnement_travail':
        return [
          QuestionModel(
            id: '1',
            moduleId: widget.module.id,
            type: 'radio',
            question: 'Quel langage de programmation utilise Flutter?',
            options: ['Java', 'Dart', 'Kotlin', 'Swift'],
            correctAnswer: 1,
            points: 10,
          ),
          QuestionModel(
            id: '2',
            moduleId: widget.module.id,
            type: 'mcq',
            question:
                'Quels outils peuvent être utilisés pour développer avec Flutter?',
            options: ['VS Code', 'Android Studio', 'IntelliJ IDEA', 'Xcode'],
            correctAnswer: [0, 1, 2],
            points: 10,
          ),
          QuestionModel(
            id: '3',
            moduleId: widget.module.id,
            type: 'matching',
            question: 'Associez les commandes Flutter à leurs fonctions',
            options: [
              'flutter create',
              'flutter run',
              'flutter doctor',
              'flutter build',
              'Créer un projet',
              'Lancer l\'app',
              'Vérifier l\'installation',
              'Compiler l\'app',
            ],
            correctAnswer: null,
            points: 10,
            matchingPairs: {
              'flutter create': 'Créer un projet',
              'flutter run': 'Lancer l\'app',
              'flutter doctor': 'Vérifier l\'installation',
              'flutter build': 'Compiler l\'app',
            },
          ),
        ];

      case 'widgets':
        return [
          QuestionModel(
            id: '4',
            moduleId: widget.module.id,
            type: 'radio',
            question:
                'Quel widget est utilisé pour créer un composant sans état?',
            options: [
              'StatefulWidget',
              'StatelessWidget',
              'InheritedWidget',
              'Provider'
            ],
            correctAnswer: 1,
            points: 10,
          ),
          QuestionModel(
            id: '5',
            moduleId: widget.module.id,
            type: 'mcq',
            question: 'Quels sont des widgets de mise en page?',
            options: ['Row', 'Text', 'Column', 'Stack'],
            correctAnswer: [0, 2, 3],
            points: 10,
          ),
        ];

      case 'state_management':
        return [
          QuestionModel(
            id: '6',
            moduleId: widget.module.id,
            type: 'radio',
            question:
                'Quelle solution de gestion d\'état est recommandée par Google?',
            options: ['GetX', 'Provider', 'Bloc', 'Redux'],
            correctAnswer: 1,
            points: 10,
          ),
          QuestionModel(
            id: '7',
            moduleId: widget.module.id,
            type: 'mcq',
            question: 'Quelles sont des solutions de state management?',
            options: ['Provider', 'Bloc', 'GetX', 'HTTP'],
            correctAnswer: [0, 1, 2],
            points: 10,
          ),
        ];

      case 'api':
        return [
          QuestionModel(
            id: '8',
            moduleId: widget.module.id,
            type: 'radio',
            question: 'Quel package est utilisé pour faire des requêtes HTTP?',
            options: ['dio', 'http', 'provider', 'Les deux premiers'],
            correctAnswer: 3,
            points: 10,
          ),
          QuestionModel(
            id: '9',
            moduleId: widget.module.id,
            type: 'mcq',
            question: 'Quelles méthodes HTTP existent?',
            options: ['GET', 'POST', 'FETCH', 'DELETE'],
            correctAnswer: [0, 1, 3],
            points: 10,
          ),
        ];

      default:
        return [];
    }
  }

  void _handleAnswer(dynamic answer) {
    setState(() {
      _userAnswers[_currentQuestionIndex] = answer;
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() => _currentQuestionIndex++);
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() => _currentQuestionIndex--);
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  int _calculateScore() {
    int score = 0;
    for (int i = 0; i < _questions.length; i++) {
      final question = _questions[i];
      final userAnswer = _userAnswers[i];

      if (question.type == 'mcq') {
        final correctAnswers = (question.correctAnswer as List).cast<int>();
        final userAnswersList = (userAnswer as List?)?.cast<int>() ?? [];
        if (correctAnswers
                .toSet()
                .difference(userAnswersList.toSet())
                .isEmpty &&
            userAnswersList
                .toSet()
                .difference(correctAnswers.toSet())
                .isEmpty) {
          score += question.points;
        }
      } else if (question.type == 'radio') {
        if (userAnswer == question.correctAnswer) {
          score += question.points;
        }
      } else if (question.type == 'matching') {
        final userMatches = userAnswer as Map<String, String>?;
        final correctMatches = question.matchingPairs!;
        int correctCount = 0;
        userMatches?.forEach((key, value) {
          if (correctMatches[key] == value) {
            correctCount++;
          }
        });
        if (correctCount == correctMatches.length) {
          score += question.points;
        }
      }
    }
    return score;
  }

  Future<void> _submitQuiz() async {
    final authService = context.read<AuthService>();
    if (authService.currentUser == null) return;

    final score = _calculateScore();
    final result = QuizResultModel(
      userId: authService.currentUser!.uid,
      moduleId: widget.module.id,
      score: score,
      totalQuestions: _questions.length,
      completedAt: DateTime.now(),
    );

    await _firestoreService.saveQuizResult(result);

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => QuizResultScreen(
            result: result,
            module: widget.module,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.module.title),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.module.title),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.quiz_outlined,
                size: 80,
                color: Colors.grey,
              ),
              const SizedBox(height: 16),
              const Text(
                'Aucun quiz disponible pour ce module',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Retour',
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      );
    }

    final currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.module.title} - Quiz'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '${_currentQuestionIndex + 1}/${_questions.length}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress bar
          LinearProgressIndicator(
            value: (_currentQuestionIndex + 1) / _questions.length,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(
              Color(widget.module.color),
            ),
          ),

          // Question content
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _questions.length,
              onPageChanged: (index) {
                setState(() => _currentQuestionIndex = index);
              },
              itemBuilder: (context, index) {
                final question = _questions[index];
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Color(widget.module.color).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star,
                              color: Color(widget.module.color),
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${question.points} points',
                              style: TextStyle(
                                color: Color(widget.module.color),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      if (question.type == 'mcq')
                        MCQQuestionWidget(
                          question: question,
                          selectedAnswers:
                              (_userAnswers[index] as List?)?.cast<int>() ?? [],
                          onAnswerSelected: (answerIndex) {
                            List<int> answers =
                                (_userAnswers[index] as List?)?.cast<int>() ??
                                    [];
                            if (answers.contains(answerIndex)) {
                              answers.remove(answerIndex);
                            } else {
                              answers.add(answerIndex);
                            }
                            _handleAnswer(answers);
                          },
                          showResults: _showResults,
                        )
                      else if (question.type == 'radio')
                        RadioQuestionWidget(
                          question: question,
                          selectedAnswer: _userAnswers[index] as int?,
                          onAnswerSelected: (answerIndex) {
                            _handleAnswer(answerIndex);
                          },
                          showResults: _showResults,
                        )
                      else if (question.type == 'matching')
                        MatchingQuestionWidget(
                          question: question,
                          userMatches:
                              (_userAnswers[index] as Map<String, String>?) ??
                                  {},
                          onMatch: (left, right) {
                            Map<String, String> matches =
                                Map<String, String>.from((_userAnswers[index]
                                        as Map<String, String>?) ??
                                    {});
                            matches[left] = right;
                            _handleAnswer(matches);
                          },
                          showResults: _showResults,
                        ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Navigation buttons
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                if (_currentQuestionIndex > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _previousQuestion,
                      child: const Text('Précédent'),
                    ),
                  ),
                if (_currentQuestionIndex > 0) const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: CustomButton(
                    text: _currentQuestionIndex < _questions.length - 1
                        ? 'Suivant'
                        : 'Terminer',
                    onPressed: () {
                      if (_currentQuestionIndex < _questions.length - 1) {
                        _nextQuestion();
                      } else {
                        _submitQuiz();
                      }
                    },
                    backgroundColor: Color(widget.module.color),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
