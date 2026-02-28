import 'package:flutter/material.dart';
import '../../models/module_model.dart';
import '../../widgets/custom_button.dart';
import '../quiz/quiz_screen.dart';

class ModuleDetailScreen extends StatelessWidget {
  final ModuleModel module;

  const ModuleDetailScreen({
    super.key,
    required this.module,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                module.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(0, 1),
                      blurRadius: 3,
                      color: Colors.black45,
                    ),
                  ],
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(module.color),
                      Color(module.color).withOpacity(0.7),
                    ],
                  ),
                ),
                child: Center(
                  child: Text(
                    module.icon,
                    style: const TextStyle(fontSize: 80),
                  ),
                ),
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Description
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(module.color).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Color(module.color),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            module.description,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Contenu du cours
                  Text(
                    'Contenu du Cours',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),

                  const SizedBox(height: 16),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        module.content,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              height: 1.6,
                            ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Boutons d'action
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: 'Commencer le Quiz',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => QuizScreen(
                                  module: module,
                                ),
                              ),
                            );
                          },
                          backgroundColor: Color(module.color),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Informations supplémentaires
                  _buildInfoTile(
                    context,
                    icon: Icons.quiz_outlined,
                    title: 'Types de Questions',
                    subtitle: 'QCM, Choix Multiple, Matching',
                  ),

                  _buildInfoTile(
                    context,
                    icon: Icons.star_outline,
                    title: 'Points',
                    subtitle: '10 points par question',
                  ),

                  _buildInfoTile(
                    context,
                    icon: Icons.timer_outlined,
                    title: 'Durée',
                    subtitle: 'Pas de limite de temps',
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Color(module.color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: Color(module.color),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
