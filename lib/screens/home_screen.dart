import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../data/tech_content_data.dart';
import '../data/video_tutorial_data.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';
import '../models/tech_model.dart';
import '../models/video_tutorial_model.dart';
import '../widgets/tech_background.dart';
import 'detail_screen.dart';
import 'login_screen.dart';
import 'video_tutorials_screen.dart';
import 'ai_tutor_screen.dart';
import '../data/quiz_data.dart';
import 'weekly_test_screen.dart';
import 'visual_learning_screen.dart';
import 'puzzle_screen.dart';
import 'mini_project_builder_screen.dart';
import '../services/pdf_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategoryKey = 'all';
  final Set<String> _favoriteIds = <String>{};
  final Set<String> _completedIds = <String>{};
  final List<String> _recentlyViewedIds = <String>[];
  int _currentIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0C213C),
        title: const Text('Confirm Logout', style: TextStyle(color: Colors.white, fontFamily: 'monospace')),
        content: const Text('Are you sure you want to sign out?', style: TextStyle(color: Color(0xFFCBE8FF), fontFamily: 'monospace')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel', style: TextStyle(color: Color(0xFF84E6FF)))),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFFF5252)),
            child: const Text('Logout', style: TextStyle(fontFamily: 'monospace')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final techList = buildTechCatalog();
    final videoTutorials = buildVideoTutorialCatalog();

    return TechBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(t.appTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'monospace')),
          actions: [
            IconButton(
              icon: Icon(MyApp.of(context).isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
              onPressed: MyApp.of(context).toggleThemeMode,
            ),
          ],
        ),
        body: IndexedStack(
          index: _currentIndex,
          children: [
            _buildDashboardSection(context, t, techList),
            _buildLearnSection(context, t, techList, videoTutorials),
            _buildActivitiesSection(context, t),
            _buildProjectsSection(context, t),
            _buildSettingsSection(context, t),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AiTutorScreen())),
          backgroundColor: const Color(0xFF7AEAFF),
          foregroundColor: const Color(0xFF032F44),
          child: const Icon(Icons.rocket_launch_rounded),
        ).animate(onPlay: (c) => c.repeat()).shimmer(duration: 2.seconds, color: Colors.white30),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF0C1D33),
          selectedItemColor: const Color(0xFF7AEAFF),
          unselectedItemColor: Colors.white54,
          selectedFontSize: 10,
          unselectedFontSize: 10,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book_rounded), label: 'Learn'),
            BottomNavigationBarItem(icon: Icon(Icons.explore_rounded), label: 'Tasks'),
            BottomNavigationBarItem(icon: Icon(Icons.rocket_launch_rounded), label: 'Build'),
            BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'Tools'),
          ],
        ),
      ),
    );
  }

  // --- 1. DASHBOARD ---
  Widget _buildDashboardSection(BuildContext context, AppLocalizations t, List<TechModel> allTech) {
    final techById = {for (final tech in allTech) tech.id: tech};
    final lastTech = _recentlyViewedIds.isNotEmpty ? techById[_recentlyViewedIds.first] : allTech.first;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _HeaderSection(completedCount: _completedIds.length, totalCount: allTech.length),
        const SizedBox(height: 18),
        _DashboardSearch(onTap: () => setState(() => _currentIndex = 1), hint: t.searchHint),
        const SizedBox(height: 24),
        _HeroContinueCard(tech: lastTech!, onTap: () => _openDetail(lastTech, t)),
        const SizedBox(height: 24),
        _FeatureGrid(context: context, t: t),
        const SizedBox(height: 24),
        const _TechFactCard(),
      ],
    );
  }

  // --- 2. LEARN ---
  Widget _buildLearnSection(BuildContext context, AppLocalizations t, List<TechModel> techList, List<VideoTutorialModel> vids) {
    final query = _searchController.text.trim().toLowerCase();
    final filteredList = techList.where((tech) {
      final matchesSearch = query.isEmpty || tech.title.toLowerCase().contains(query);
      final matchesCategory = _selectedCategoryKey == 'all' || 
          (_selectedCategoryKey == 'favorites' ? _favoriteIds.contains(tech.id) : tech.categoryKey == _selectedCategoryKey);
      return matchesSearch && matchesCategory;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          controller: _searchController,
          onChanged: (_) => setState(() {}),
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Search tech catalog...',
            prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF7AEAFF)),
            filled: true,
            fillColor: Colors.white.withOpacity(0.05),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 16),
        _buildCategoryFilterRow(),
        const SizedBox(height: 20),
        _buildStandardTechGrid(filteredList),
        const SizedBox(height: 30),
        _StandardSmallCard(title: 'Video Lessons', subtitle: '${vids.length} tutorials ready', icon: Icons.play_circle_fill_rounded, color: Colors.redAccent,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => VideoTutorialsScreen(tutorials: vids)))),
      ],
    );
  }

  Widget _buildCategoryFilterRow() {
    final cats = [const _CategoryChipData('all', 'All'), const _CategoryChipData('favorites', 'Fav'), const _CategoryChipData('mobile', 'Mobile'), const _CategoryChipData('frontend', 'Web'), const _CategoryChipData('backend', 'API')];
    return Wrap(spacing: 8, children: cats.map((cat) {
      final isSel = _selectedCategoryKey == cat.key;
      return ChoiceChip(label: Text(cat.label, style: const TextStyle(fontSize: 12)), selected: isSel, onSelected: (v) => setState(() => _selectedCategoryKey = v ? cat.key : 'all'), selectedColor: const Color(0xFF7AEAFF), backgroundColor: const Color(0xFF0C1D33), labelStyle: TextStyle(color: isSel ? Colors.black : Colors.white));
    }).toList());
  }

  // --- 3. ACTIVITIES ---
  Widget _buildActivitiesSection(BuildContext context, AppLocalizations t) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _StandardSmallCard(title: 'Visual Learning', subtitle: 'Step-by-step roadmap!', icon: Icons.auto_graph_rounded, color: Colors.purpleAccent,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const VisualLearningScreen()))),
        _StandardSmallCard(title: 'Weekly Test', subtitle: 'Assess your skills!', icon: Icons.assignment_rounded, color: Colors.tealAccent,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WeeklyTestScreen(quiz: weeklyQuizzes.first)))),
        _StandardSmallCard(title: 'Puzzle Zone', subtitle: 'Technical word games!', icon: Icons.extension_rounded, color: Colors.greenAccent,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PuzzleScreen()))),
      ],
    );
  }

  // --- 4. PROJECTS ---
  Widget _buildProjectsSection(BuildContext context, AppLocalizations t) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _StandardSmallCard(title: 'Mini Project Hub', subtitle: 'Build real-world apps!', icon: Icons.rocket_launch_rounded, color: Colors.orangeAccent,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MiniProjectBuilderScreen()))),
      ],
    );
  }

  // --- 5. SETTINGS & TOOLS (RESTORING PDF & LANG) ---
  Widget _buildSettingsSection(BuildContext context, AppLocalizations t) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Resource Hub', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 16),
        _StandardSmallCard(title: 'Download Full PDF', subtitle: 'Export all tech summaries', icon: Icons.picture_as_pdf_rounded, color: Colors.redAccent,
          onTap: () => PdfService.generateAndPrintTechPdf(buildTechCatalog().first)),
        const Divider(color: Colors.white10, height: 32),
        const Text('Localization', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 16),
        _LangButton(label: t.english, icon: Icons.language, onTap: () => MyApp.of(context).changeLanguage(const Locale('en'))),
        _LangButton(label: t.marathi, icon: Icons.language, onTap: () => MyApp.of(context).changeLanguage(const Locale('mr'))),
        _LangButton(label: t.hindi, icon: Icons.language, onTap: () => MyApp.of(context).changeLanguage(const Locale('hi'))),
        const SizedBox(height: 32),
        ListTile(onTap: () => _handleLogout(context), leading: const Icon(Icons.logout_rounded, color: Colors.redAccent), title: const Text('Logout Account', style: TextStyle(color: Colors.white54))),
      ],
    );
  }

  // --- SHARED HELPERS ---
  void _openDetail(TechModel tech, AppLocalizations t) {
    setState(() { _recentlyViewedIds.remove(tech.id); _recentlyViewedIds.insert(0, tech.id); });
    Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(tech: tech, title: tech.title, description: tech.description, pages: tech.pages, isFavorite: _favoriteIds.contains(tech.id), isCompleted: _completedIds.contains(tech.id), addToFavoritesLabel: t.addToFavorites, removeFromFavoritesLabel: t.removeFromFavorites, onToggleFavorite: () => setState(() => _favoriteIds.contains(tech.id) ? _favoriteIds.remove(tech.id) : _favoriteIds.add(tech.id)), onToggleComplete: () => setState(() => _completedIds.contains(tech.id) ? _completedIds.remove(tech.id) : _completedIds.add(tech.id)))));
  }

  Widget _buildStandardTechGrid(List<TechModel> list) {
    return GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.85, mainAxisSpacing: 16, crossAxisSpacing: 16), itemCount: list.length, itemBuilder: (context, index) {
      final tech = list[index];
      return _GridTechCard(tech: tech, isFavorite: _favoriteIds.contains(tech.id), isCompleted: _completedIds.contains(tech.id), onToggleFavorite: () => setState(() => _favoriteIds.contains(tech.id) ? _favoriteIds.remove(tech.id) : _favoriteIds.add(tech.id)), onToggleComplete: () => setState(() => _completedIds.contains(tech.id) ? _completedIds.remove(tech.id) : _completedIds.add(tech.id)), onTap: () => _openDetail(tech, AppLocalizations.of(context)!));
    });
  }
}

// --- UI WIDGETS ---

class _HeaderSection extends StatelessWidget {
  final int completedCount, totalCount;
  const _HeaderSection({required this.completedCount, required this.totalCount});
  @override
  Widget build(BuildContext context) {
    final progress = totalCount > 0 ? completedCount / totalCount : 0.0;
    return Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF0D2748), Color(0xFF1B4976)]), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFF40D4FF).withOpacity(0.4))), child: Row(children: [const CircleAvatar(radius: 28, backgroundColor: Color(0xFF7AEAFF), child: Icon(Icons.person_outline_rounded, color: Color(0xFF0D1B2A))), const SizedBox(width: 16), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Welcome Explorer!', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)), Text('$completedCount of $totalCount units reached', style: const TextStyle(color: Colors.white60, fontSize: 12))])), Stack(alignment: Alignment.center, children: [CircularProgressIndicator(value: progress, backgroundColor: Colors.white10, color: const Color(0xFF7AEAFF), strokeWidth: 5), Text('${(progress * 100).toInt()}%', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))])])).animate().fadeIn().slideX();
  }
}

class _DashboardSearch extends StatelessWidget {
  final VoidCallback onTap; final String hint;
  const _DashboardSearch({required this.onTap, required this.hint});
  @override
  Widget build(BuildContext context) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16), child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white10)), child: Row(children: [const Icon(Icons.search_rounded, color: Color(0xFF7AEAFF), size: 20), const SizedBox(width: 12), Text(hint, style: const TextStyle(color: Colors.white24, fontSize: 14))])));
}

class _HeroContinueCard extends StatelessWidget {
  final TechModel tech; final VoidCallback onTap;
  const _HeroContinueCard({required this.tech, required this.onTap});
  @override
  Widget build(BuildContext context) => Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF1A3B5D), Color(0xFF0D2137)]), border: Border.all(color: const Color(0xFF7AEAFF).withOpacity(0.5)), boxShadow: [BoxShadow(color: const Color(0xFF00C2FF).withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 8))]), child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(24), child: Padding(padding: const EdgeInsets.all(22), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Row(children: [Icon(Icons.bolt_rounded, color: Colors.yellowAccent, size: 18), SizedBox(width: 8), Text('CONTINUE LEARNING', style: TextStyle(color: Color(0xFF7AEAFF), fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 1.5))]), const SizedBox(height: 12), Text(tech.title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)), const SizedBox(height: 4), Text(tech.description, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white70, fontSize: 13)), const SizedBox(height: 20), Row(children: [const Text('Keep pushing forward!', style: TextStyle(color: Color(0xFF7AEAFF), fontWeight: FontWeight.bold, fontSize: 12)), const Spacer(), const Icon(Icons.play_circle_fill_rounded, color: Color(0xFF7AEAFF), size: 32)])])))).animate().scale(delay: 200.ms);
}

class _FeatureGrid extends StatelessWidget {
  final BuildContext context; final AppLocalizations t;
  const _FeatureGrid({required this.context, required this.t});
  @override
  Widget build(BuildContext context) => GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, mainAxisSpacing: 16, crossAxisSpacing: 16, childAspectRatio: 1, children: [
    _BentoCard(title: 'Roadmaps', desc: 'Visual Map', icon: Icons.map_rounded, color: Colors.purpleAccent, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const VisualLearningScreen()))),
    _BentoCard(title: 'Testing', desc: 'Quiz Zone', icon: Icons.quiz_rounded, color: Colors.tealAccent, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WeeklyTestScreen(quiz: weeklyQuizzes.first)))),
    _BentoCard(title: 'Puzzle', desc: 'Technical', icon: Icons.extension_rounded, color: Colors.greenAccent, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PuzzleScreen()))),
    _BentoCard(title: 'Projects', desc: 'Mini Hub', icon: Icons.build_circle_rounded, color: Colors.orangeAccent, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MiniProjectBuilderScreen()))),
  ]);
}

class _BentoCard extends StatelessWidget {
  final String title, desc; final IconData icon; final Color color; final VoidCallback onTap;
  const _BentoCard({required this.title, required this.desc, required this.icon, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) => Container(decoration: BoxDecoration(color: color.withOpacity(0.06), borderRadius: BorderRadius.circular(24), border: Border.all(color: color.withOpacity(0.25))), child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(24), child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle), child: Icon(icon, color: color, size: 24)), const Spacer(), Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)), Text(desc, style: const TextStyle(color: Colors.white54, fontSize: 11)), const SizedBox(height: 8), Align(alignment: Alignment.bottomRight, child: Icon(Icons.arrow_forward_rounded, color: color, size: 14))])))).animate().fadeIn(delay: 400.ms).scale();
}

class _GridTechCard extends StatelessWidget {
  final TechModel tech; final bool isFavorite, isCompleted; final VoidCallback onToggleFavorite, onToggleComplete, onTap;
  const _GridTechCard({required this.tech, required this.isFavorite, required this.isCompleted, required this.onToggleFavorite, required this.onToggleComplete, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(color: const Color(0xFF0C1D33), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16), child: Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Icon(Icons.code_rounded, color: isCompleted ? Colors.greenAccent : Colors.blueAccent), IconButton(icon: Icon(isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: Colors.redAccent, size: 20), onPressed: onToggleFavorite)]), const Spacer(), Text(tech.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)), Text('${tech.lessonCount} lessons', style: const TextStyle(color: Colors.white54, fontSize: 11))]))));
}

class _StandardSmallCard extends StatelessWidget {
  final String title, subtitle; final IconData icon; final Color color; final VoidCallback onTap;
  const _StandardSmallCard({required this.title, required this.subtitle, required this.icon, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.only(bottom: 12), color: const Color(0xFF0C1D33), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: color.withOpacity(0.2))), child: ListTile(onTap: onTap, leading: Icon(icon, color: color, size: 28), title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), subtitle: Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)), trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white24, size: 16)));
}

class _LangButton extends StatelessWidget {
  final String label; final IconData icon; final VoidCallback onTap;
  const _LangButton({required this.label, required this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) => ListTile(onTap: onTap, contentPadding: const EdgeInsets.symmetric(horizontal: 4), leading: Icon(icon, color: const Color(0xFF7AEAFF), size: 18), title: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14)), trailing: const Icon(Icons.radio_button_off, color: Colors.white24, size: 16));
}

class _TechFactCard extends StatefulWidget {
  const _TechFactCard();
  @override
  State<_TechFactCard> createState() => _TechFactCardState();
}
class _TechFactCardState extends State<_TechFactCard> {
  final List<String> _facts = ["Flutter is awesome!", "Dart is fast!", "Python is simple!"];
  late String _currentFact;
  @override
  void initState() { super.initState(); _currentFact = _facts[Random().nextInt(_facts.length)]; }
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF0C1D33), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.blueAccent.withOpacity(0.2))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Row(children: [Icon(Icons.lightbulb_rounded, color: Colors.yellowAccent), SizedBox(width: 8), Text('Quick Tip', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]), const SizedBox(height: 10), Text(_currentFact, style: const TextStyle(color: Colors.white70))]));
}

class _CategoryChipData { final String key, label; const _CategoryChipData(this.key, this.label); }
