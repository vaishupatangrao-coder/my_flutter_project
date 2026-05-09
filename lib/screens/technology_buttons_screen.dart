import 'package:flutter/material.dart';

import '../models/tech_model.dart';
import '../widgets/results_background.dart';
import 'detail_screen.dart';

class TechnologyButtonsScreen extends StatelessWidget {
  final List<TechModel> technologies;
  final bool Function(String techId) isFavorite;
  final bool Function(String techId) isCompleted;
  final ValueChanged<String> onToggleFavorite;
  final ValueChanged<String> onToggleComplete;
  final ValueChanged<String> onViewed;
  final String addToFavoritesLabel;
  final String removeFromFavoritesLabel;

  const TechnologyButtonsScreen({
    super.key,
    required this.technologies,
    required this.isFavorite,
    required this.isCompleted,
    required this.onToggleFavorite,
    required this.onToggleComplete,
    required this.onViewed,
    required this.addToFavoritesLabel,
    required this.removeFromFavoritesLabel,
  });

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top + kToolbarHeight + 12;

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: const Text('Technology Buttons'),
      ),
      body: ResultsBackground(
        child: ListView(
          padding: EdgeInsets.fromLTRB(16, topInset, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF7A3819), Color(0xFF8F4C2A)],
                ),
                border: Border.all(color: const Color(0xFFFFC26B)),
              ),
              child: Text(
                'Results: ${technologies.length}\nTap any button to open full pages.',
                style: const TextStyle(
                  color: Color(0xFFFFE5BF),
                  fontWeight: FontWeight.w700,
                  height: 1.35,
                  fontFamily: 'monospace',
                ),
              ),
            ),
            const SizedBox(height: 14),
            if (technologies.isEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: const Color(0xFF5C2A16).withValues(alpha: 0.86),
                  border: Border.all(color: const Color(0xFFFFB064)),
                ),
                child: const Text(
                  'No technologies found for this filter.',
                  style: TextStyle(color: Color(0xFFFFE3C5)),
                ),
              )
            else
              ...technologies.map(
                (tech) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF7F3918),
                        foregroundColor: const Color(0xFFFFE4C2),
                        side: const BorderSide(color: Color(0xFFFFB768)),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        onViewed(tech.id);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailScreen(
                              tech: tech,
                              title: tech.title,
                              description: tech.description,
                              pages: tech.pages,
                              isFavorite: isFavorite(tech.id),
                              isCompleted: isCompleted(tech.id),
                              addToFavoritesLabel: addToFavoritesLabel,
                              removeFromFavoritesLabel:
                                  removeFromFavoritesLabel,
                              onToggleFavorite: () {
                                onToggleFavorite(tech.id);
                              },
                              onToggleComplete: () {
                                onToggleComplete(tech.id);
                              },
                            ),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          const Icon(Icons.touch_app_rounded),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              tech.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontFamily: 'monospace',
                              ),
                            ),
                          ),
                          const Icon(Icons.arrow_forward_rounded),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
