import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppConstants {
  // Configuration de l'application
  static const String appName = 'Quiz Flutter';
  static const String appVersion = '1.0.0';
  static const String appDescription =
      'Maîtrisez Flutter avec des quiz interactifs';

  // Couleurs principales (cohérentes avec theme.dart)
  static const Color primaryColor = Color(0xFF4361EE);
  static const Color secondaryColor = Color(0xFF7209B7);
  static const Color tertiaryColor = Color(0xFF4CC9F0);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color errorColor = Color(0xFFF44336);
  static const Color warningColor = Color(0xFFFF9800);
  static const Color infoColor = Color(0xFF2196F3);

  // Couleurs de l'interface
  static const Color backgroundColor = Color(0xFFF8F9FA);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color textPrimaryColor = Color(0xFF1A1A1A);
  static const Color textSecondaryColor = Color(0xFF666666);
  static const Color textTertiaryColor = Color(0xFF999999);
  static const Color borderColor = Color(0xFFDEE2E6);
  static const Color surfaceVariantColor = Color(0xFFF0F0F0);

  // Dégradés
  static const List<Color> primaryGradient = [
    Color(0xFF4361EE),
    Color(0xFF3A0CA3),
  ];

  static const List<Color> successGradient = [
    Color(0xFF4CAF50),
    Color(0xFF2E7D32),
  ];

  static const List<Color> warningGradient = [
    Color(0xFFFF9800),
    Color(0xFFEF6C00),
  ];

  static const List<Color> dangerGradient = [
    Color(0xFFF44336),
    Color(0xFFC62828),
  ];

  // Configurations Firebase
  static const String usersCollection = 'users';
  static const String modulesCollection = 'modules';
  static const String questionsCollection = 'questions';
  static const String quizResultsCollection = 'quiz_results';
  static const String userProgressCollection = 'user_progress';

  // Messages et textes
  static const String welcomeMessage = 'Bienvenue dans Quiz Flutter';
  static const String appSlogan = 'Apprenez, Testez, Excellez';

  // URLs et ressources
  static const String privacyPolicyUrl = 'https://votre-site.com/privacy';
  static const String termsOfServiceUrl = 'https://votre-site.com/terms';
  static const String supportEmail = 'support@quizflutter.com';

  // Configuration des quiz
  static const int quizTimeLimitSeconds = 1800; // 30 minutes
  static const int questionsPerQuiz = 10;
  static const int passingScore = 70; // 70%
  static const int maxAttemptsPerModule = 3;

  // Récompenses et points
  static const int pointsPerCorrectAnswer = 10;
  static const int pointsPerCompletedModule = 100;
  static const int pointsPerPerfectScore = 50;

  // Modules par défaut
  static final List<Map<String, dynamic>> modules = [
    {
      'id': 'environnement_travail',
      'title': 'Environnement de Travail',
      'description': 'Installez et configurez Flutter',
      'icon': Icons.code,
      'color': Color(0xFF4361EE),
      'difficulty': 'Débutant',
      'estimatedTime': '2 heures',
      'questionCount': 15,
    },
    {
      'id': 'widgets',
      'title': 'Widgets Flutter',
      'description': 'Maîtrisez les composants UI',
      'icon': Icons.widgets,
      'color': Color(0xFF3A0CA3),
      'difficulty': 'Débutant',
      'estimatedTime': '3 heures',
      'questionCount': 20,
    },
    {
      'id': 'state_management',
      'title': 'State Management',
      'description': 'Gérez l\'état de votre application',
      'icon': Icons.sync,
      'color': Color(0xFF7209B7),
      'difficulty': 'Intermédiaire',
      'estimatedTime': '4 heures',
      'questionCount': 25,
    },
    {
      'id': 'api',
      'title': 'Intégration API',
      'description': 'Connectez-vous à des services externes',
      'icon': Icons.cloud,
      'color': Color(0xFFF72585),
      'difficulty': 'Intermédiaire',
      'estimatedTime': '3 heures',
      'questionCount': 18,
    },
    {
      'id': 'navigation',
      'title': 'Navigation',
      'description': 'Naviguez entre les écrans',
      'icon': Icons.navigation,
      'color': Color(0xFF4CC9F0),
      'difficulty': 'Débutant',
      'estimatedTime': '2 heures',
      'questionCount': 12,
    },
    {
      'id': 'database',
      'title': 'Base de données',
      'description': 'Stockez les données localement',
      'icon': Icons.storage,
      'color': Color(0xFF4CAF50),
      'difficulty': 'Avancé',
      'estimatedTime': '5 heures',
      'questionCount': 22,
    },
    {
      'id': 'animations',
      'title': 'Animations',
      'description': 'Animez vos interfaces',
      'icon': Icons.animation,
      'color': Color(0xFFFF9800),
      'difficulty': 'Avancé',
      'estimatedTime': '4 heures',
      'questionCount': 16,
    },
    {
      'id': 'deploiement',
      'title': 'Déploiement',
      'description': 'Publiez votre application',
      'icon': Icons.rocket_launch,
      'color': Color(0xFF9C27B0),
      'difficulty': 'Intermédiaire',
      'estimatedTime': '3 heures',
      'questionCount': 14,
    },
  ];

  // Niveaux d'expérience
  static final Map<int, String> experienceLevels = {
    0: 'Débutant',
    100: 'Apprenti',
    500: 'Intermédiaire',
    1000: 'Avancé',
    2000: 'Expert',
    5000: 'Maître',
  };

  // Badges et réalisations
  static final List<Map<String, dynamic>> achievements = [
    {
      'id': 'first_quiz',
      'title': 'Premier Quiz',
      'description': 'Complétez votre premier quiz',
      'icon': Icons.emoji_events,
      'color': Colors.amber,
    },
    {
      'id': 'perfect_score',
      'title': 'Score Parfait',
      'description': 'Obtenez 100% à un quiz',
      'icon': Icons.star,
      'color': Colors.yellow,
    },
    {
      'id': 'quick_learner',
      'title': 'Apprenant Rapide',
      'description': 'Complétez 3 modules en 24h',
      'icon': Icons.flash_on,
      'color': Colors.orange,
    },
    {
      'id': 'master',
      'title': 'Maître Flutter',
      'description': 'Complétez tous les modules',
      'icon': Icons.verified,
      'color': Colors.purple,
    },
  ];

  // Types de questions
  static const List<String> questionTypes = [
    'multiple_choice',
    'true_false',
    'matching',
    'code_completion',
    'drag_drop',
  ];

  // Difficultés
  static const List<String> difficulties = [
    'Débutant',
    'Intermédiaire',
    'Avancé',
    'Expert',
  ];

  // Messages d'erreur
  static const Map<String, String> errorMessages = {
    'network_error': 'Erreur de connexion. Vérifiez votre internet.',
    'auth_error': 'Erreur d\'authentification. Vérifiez vos identifiants.',
    'firestore_error': 'Erreur de base de données. Réessayez plus tard.',
    'unknown_error': 'Une erreur inattendue est survenue.',
    'quiz_completed': 'Vous avez déjà complété ce quiz.',
    'time_expired': 'Le temps est écoulé.',
  };

  // Messages de succès
  static const Map<String, String> successMessages = {
    'quiz_completed': 'Quiz terminé avec succès!',
    'profile_updated': 'Profil mis à jour!',
    'module_unlocked': 'Nouveau module débloqué!',
    'achievement_unlocked': 'Réussite débloquée!',
  };

  // Chemins d'images
  static const String logoPath = 'assets/images/logo.png';
  static const String splashPath = 'assets/images/splash.png';
  static const String placeholderPath = 'assets/images/placeholder.png';
  static const String googleIconPath = 'assets/icons/google.svg';
  static const String appleIconPath = 'assets/icons/apple.svg';
  static const String facebookIconPath = 'assets/icons/facebook.svg';

  // Tailles et espacements (à utiliser dans theme.dart)
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 12.0;
  static const double cardElevation = 2.0;
  static const double buttonHeight = 56.0;
  static const double iconSize = 24.0;

  // Animations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration splashDuration = Duration(seconds: 2);
  static const Duration snackbarDuration = Duration(seconds: 3);

  // Méthodes utilitaires
  static String getDifficultyIcon(String difficulty) {
    switch (difficulty) {
      case 'Débutant':
        return '🌱';
      case 'Intermédiaire':
        return '🚀';
      case 'Avancé':
        return '⚡';
      case 'Expert':
        return '🏆';
      default:
        return '📚';
    }
  }

  static Color getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Débutant':
        return Colors.green;
      case 'Intermédiaire':
        return Colors.blue;
      case 'Avancé':
        return Colors.orange;
      case 'Expert':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  static String formatTime(int seconds) {
    final int hours = seconds ~/ 3600;
    final int minutes = (seconds % 3600) ~/ 60;
    final int remainingSeconds = seconds % 60;

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else if (minutes > 0) {
      return '${minutes}m ${remainingSeconds}s';
    } else {
      return '${remainingSeconds}s';
    }
  }

  static String calculatePercentage(int correct, int total) {
    if (total == 0) return '0%';
    final percentage = (correct / total * 100).round();
    return '$percentage%';
  }

  static String getExperienceLevel(int points) {
    final levels = experienceLevels.entries.toList()
      ..sort((a, b) => b.key.compareTo(a.key));

    for (var level in levels) {
      if (points >= level.key) {
        return level.value;
      }
    }
    return 'Débutant';
  }

  static IconData getQuestionTypeIcon(String type) {
    switch (type) {
      case 'multiple_choice':
        return Icons.check_circle_outline;
      case 'true_false':
        return Icons.toggle_on;
      case 'matching':
        return Icons.shuffle;
      case 'code_completion':
        return Icons.code;
      case 'drag_drop':
        return Icons.touch_app;
      default:
        return Icons.help_outline;
    }
  }
}
