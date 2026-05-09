import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../widgets/tech_background.dart';

class VisualLearningScreen extends StatefulWidget {
  const VisualLearningScreen({super.key});

  @override
  State<VisualLearningScreen> createState() => _VisualLearningScreenState();
}

class _VisualLearningScreenState extends State<VisualLearningScreen> {
  int _activeModuleIndex = 0;

  final List<VisualModule> _modules = [
    VisualModule(
      title: 'Flutter Widget Tree',
      icon: Icons.account_tree_rounded,
      color: Colors.blue,
      description: 'Understanding how widgets are nested to build UI.',
    ),
    VisualModule(
      title: 'Roadmap: Mobile Developer',
      icon: Icons.route_rounded,
      color: Colors.green,
      description: 'Step-by-step path to learning Flutter and Dart.',
    ),
    VisualModule(
      title: 'Roadmap: Web Developer',
      icon: Icons.laptop_chromebook_rounded,
      color: Colors.orange,
      description: 'Mastering HTML, CSS, JavaScript and React.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        title: const Text(
          'Visual Learning',
          style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Color(0xFF7AEAFF)),
        elevation: 0,
      ),
      body: TechBackground(
        child: Column(
          children: [
            // Module Switcher Tabs
            Container(
              height: 100,
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _modules.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final module = _modules[index];
                  final isSelected = _activeModuleIndex == index;
                  return InkWell(
                    onTap: () => setState(() => _activeModuleIndex = index),
                    borderRadius: BorderRadius.circular(16),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 140,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isSelected 
                          ? module.color.withValues(alpha: 0.2) 
                          : Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? module.color : Colors.white12,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            module.icon, 
                            color: isSelected ? module.color : Colors.white60,
                            size: 24,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            module.title,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.white60,
                              fontSize: 12,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              fontFamily: 'monospace',
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ).animate(target: isSelected ? 1 : 0).scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1));
                },
              ),
            ),

            // Content Area
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white10),
                ),
                child: _buildActiveModule(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveModule() {
    switch (_activeModuleIndex) {
      case 0:
        return const WidgetTreeVisualizer();
      case 1:
        return const MobileRoadmapVisualizer();
      case 2:
        return const WebRoadmapVisualizer();
      default:
        return const Center(child: Text('Work in Progress', style: TextStyle(color: Colors.white)));
    }
  }
}

class VisualModule {
  final String title;
  final IconData icon;
  final Color color;
  final String description;

  VisualModule({
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
  });
}

// --- Widget Tree Visualizer ---

class WidgetTreeVisualizer extends StatelessWidget {
  const WidgetTreeVisualizer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const Text(
            'The Widget Tree Architecture',
            style: TextStyle(color: Color(0xFF7AEAFF), fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'monospace'),
          ),
          const SizedBox(height: 10),
          const Text(
            'Everything in Flutter is a Widget.',
            style: TextStyle(color: Colors.white70, fontSize: 14, fontFamily: 'monospace'),
          ),
          const SizedBox(height: 30),
          _TreeNode(label: 'MaterialApp', color: Colors.blue[900]!),
          _TreeConnector(),
          _TreeNode(label: 'Scaffold', color: Colors.blue[800]!),
          _TreeConnector(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  _TreeNode(label: 'AppBar', color: Colors.blue[700]!),
                  const SizedBox(height: 20),
                  const Icon(Icons.arrow_downward, color: Colors.white24),
                  const SizedBox(height: 10),
                  _TreeNode(label: 'Title', color: Colors.blue[600]!, isLeaf: true),
                ],
              ),
              const SizedBox(width: 40),
              Column(
                children: [
                  _TreeNode(label: 'Body (Container)', color: Colors.blue[700]!),
                  const SizedBox(height: 20),
                  const Icon(Icons.arrow_downward, color: Colors.white24),
                  const SizedBox(height: 10),
                  _TreeNode(label: 'Column', color: Colors.blue[600]!),
                  const SizedBox(height: 20),
                  const Icon(Icons.arrow_downward, color: Colors.white24),
                  const SizedBox(height: 10),
                  _TreeNode(label: 'Text', color: Colors.blue[500]!, isLeaf: true),
                ],
              ),
            ],
          ),
        ],
      ).animate().fadeIn(duration: 500.ms).moveY(begin: 20, end: 0),
    );
  }
}

class _TreeNode extends StatelessWidget {
  final String label;
  final Color color;
  final bool isLeaf;

  const _TreeNode({required this.label, required this.color, this.isLeaf = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white24),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 8, spreadRadius: 1),
        ],
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13, fontFamily: 'monospace'),
      ),
    ).animate().scale(delay: 200.ms);
  }
}

class _TreeConnector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 2,
      color: Colors.white24,
    ).animate().scaleY(begin: 0, end: 1, duration: 400.ms);
  }
}

// --- Roadmap Visualizers ---

class MobileRoadmapVisualizer extends StatelessWidget {
  const MobileRoadmapVisualizer({super.key});

  @override
  Widget build(BuildContext context) {
    final steps = [
      'Learn Dart Basics',
      'Understand Widget Lifecycle',
      'Layout & State Management',
      'API Integration (http/dio)',
      'Persistence (SQLite/Preffs)',
      'Advanced Animations (Rive/Animate)',
      'DevOps & Deployment',
    ];

    return _buildRoadmap(steps, Colors.green);
  }
}

class WebRoadmapVisualizer extends StatelessWidget {
  const WebRoadmapVisualizer({super.key});

  @override
  Widget build(BuildContext context) {
    final steps = [
      'HTML5 & Semantic UI',
      'CSS3 (Flexbox/Grid)',
      'JavaScript (ES6+)',
      'Frontend Framework (React)',
      'State Mgmt (Redux/Zustand)',
      'Backend Basics (Node.js)',
      'Fullstack Projects',
    ];

    return _buildRoadmap(steps, Colors.orange);
  }
}

Widget _buildRoadmap(List<String> steps, Color color) {
  return ListView.builder(
    itemCount: steps.length,
    itemBuilder: (context, index) {
      return Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: color,
                  radius: 12,
                  child: Text('${index + 1}', style: const TextStyle(color: Colors.white, fontSize: 10)),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    steps[index],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
              ],
            ),
          ).animate(delay: (index * 100).ms).fadeIn().slideX(begin: -0.1),
          if (index < steps.length - 1)
            Container(height: 20, width: 2, color: color.withValues(alpha: 0.3)),
        ],
      );
    },
  );
}
