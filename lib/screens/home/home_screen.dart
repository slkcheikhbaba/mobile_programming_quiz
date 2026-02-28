import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../models/module_model.dart';
import '../../widgets/module_card.dart';
import '../../utils/constants.dart';
import 'introduction_screen.dart';
import '../modules/module_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  List<ModuleModel> _modules = [];
  Map<String, int> _userScores = {};
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    if (mounted) {
      setState(() {
        _isLoading = true;
        _hasError = false;
      });
    }

    try {
      // Charger les modules depuis Firestore
      final modulesFromFirestore = await _firestoreService.getModules();

      if (modulesFromFirestore.isNotEmpty) {
        // Utiliser les modules de Firestore s'ils existent
        _modules = modulesFromFirestore;
      } else {
        // Sinon créer des modules à partir des constantes
        _modules = await _createDefaultModules();
      }

      // Trier les modules par ordre
      _modules.sort((a, b) => a.order.compareTo(b.order));

      // Charger les scores de l'utilisateur
      await _loadUserScores();
    } catch (e) {
      print('Erreur lors du chargement: $e');
      if (mounted) {
        setState(() {
          _hasError = true;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<List<ModuleModel>> _createDefaultModules() async {
    final List<ModuleModel> defaultModules = [];

    for (int i = 0; i < AppConstants.modules.length; i++) {
      final moduleData = AppConstants.modules[i];
      final module = ModuleModel(
        id: moduleData['id']!,
        title: moduleData['title']!,
        description: moduleData['description']!,
        icon: moduleData['icon']!,
        color: moduleData['color']! as Color,
        order: i,
        isActive: true,
      );

      // Créer le module dans Firestore
      await _firestoreService.createModule(module);

      defaultModules.add(module);
    }

    return defaultModules;
  }

  Future<void> _loadUserScores() async {
    final authService = context.read<AuthService>();
    final user = authService.currentUser;

    if (user != null) {
      for (var module in _modules) {
        try {
          final score = await _firestoreService.getUserModuleScore(
            user.uid,
            module.id,
          );
          _userScores[module.id] = score;
        } catch (e) {
          print('Erreur chargement score module ${module.id}: $e');
          _userScores[module.id] = 0;
        }
      }
    }
  }

  void _signOut() async {
    final authService = context.read<AuthService>();
    final confirmed = await _showLogoutConfirmationDialog();

    if (confirmed) {
      await authService.signOut();
    }
  }

  Future<bool> _showLogoutConfirmationDialog() async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Déconnexion'),
            content: const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Annuler'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
                child: const Text('Déconnexion'),
              ),
            ],
          ),
        ) ??
        false;
  }

  Widget _buildErrorView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 16),
          Text(
            'Erreur de chargement',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text(
            'Impossible de charger les données.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _loadData,
            icon: const Icon(Icons.refresh),
            label: const Text('Réessayer'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.school_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.secondary,
          ),
          const SizedBox(height: 16),
          Text(
            'Aucun module disponible',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text(
            'Les modules seront bientôt disponibles.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeCard(BuildContext context) {
    final authService = context.watch<AuthService>();
    final userName = authService.currentUser?.displayName ??
        authService.currentUser?.email?.split('@').first ??
        'Étudiant';

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).primaryColor,
            Theme.of(context).primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bonjour, $userName! 👋',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Prêt à maîtriser Flutter ? Commencez votre apprentissage maintenant.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            const Icon(
              Icons.rocket_launch,
              color: Colors.white,
              size: 40,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Quiz Flutter',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              Icons.info_outline,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            tooltip: 'À propos',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const IntroductionScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(
              Icons.logout,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            tooltip: 'Déconnexion',
            onPressed: _signOut,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : _hasError
              ? _buildErrorView()
              : RefreshIndicator(
                  onRefresh: _loadData,
                  child: _modules.isEmpty
                      ? _buildEmptyView()
                      : ListView(
                          padding: const EdgeInsets.all(16),
                          children: [
                            _buildWelcomeCard(context),
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Modules disponibles',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium,
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.refresh,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  onPressed: _loadData,
                                  tooltip: 'Actualiser',
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            ..._modules.map((module) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: ModuleCard(
                                  module: module,
                                  score: _userScores[module.id] ?? 0,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ModuleDetailScreen(
                                          module: module,
                                        ),
                                      ),
                                    ).then((_) => _loadData());
                                  },
                                ),
                              );
                            }).toList(),
                            const SizedBox(height: 32),
                          ],
                        ),
                ),
    );
  }
}
