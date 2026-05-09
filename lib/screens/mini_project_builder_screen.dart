import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../widgets/tech_background.dart';
import '../l10n/app_localizations.dart';

class MiniProjectBuilderScreen extends StatefulWidget {
  const MiniProjectBuilderScreen({super.key});

  @override
  State<MiniProjectBuilderScreen> createState() => _MiniProjectBuilderScreenState();
}

class _MiniProjectBuilderScreenState extends State<MiniProjectBuilderScreen> {
  String _selectedTech = 'Flutter';
  String _projectSearchQuery = '';
  final List<String> _technologies = ['Flutter', 'Python', 'Web Dev', 'React', 'C++', 'Java', 'Next.js', 'Go'];

  final List<Map<String, dynamic>> _allProjects = [
    {
      'tech': 'Flutter',
      'title': 'Digital Counter App',
      'difficulty': 'Beginner',
      'goal': 'Design a simple counter app with a custom UI and animations.',
      'steps': [
        'Create a StatefulWidget.',
        'Define a variable `int _counter = 0;`.',
        'Use `Scaffold` and `FloatingActionButton`.',
        'Update state with `setState()`.',
      ],
      'code': 'void _increment() => setState(() => _counter++);',
    },
    {
      'tech': 'Flutter',
      'title': 'Profile Dashboard',
      'difficulty': 'Advanced',
      'goal': 'Design a professional profile layout with cards and statistics.',
      'steps': [
        'Use `CircleAvatar` for user profile photos.',
        'Implement `GridBuilder` for dashboard cards.',
        'Apply custom themes for advanced aesthetics.',
      ],
      'code': 'CircleAvatar(backgroundImage: NetworkImage(profileUrl), radius: 50);',
    },
    {
      'tech': 'Flutter',
      'title': 'Simple Weather UI',
      'difficulty': 'Intermediate',
      'goal': 'Craft a beautiful weather screen with icons and gradients.',
      'steps': [
        'Use `DecorationImage` for backgrounds.',
        'Add `Icon` widgets from `cupertino_icons`.',
        'Create vertical temperature lists.',
      ],
      'code': 'Icon(CupertinoIcons.cloud_sun_fill, color: Colors.yellow);',
    },
    {
      'tech': 'Python',
      'title': 'CLI Password Generator',
      'difficulty': 'Beginner',
      'goal': 'Create a script that generates a random secure password.',
      'steps': [
        'Import the `random` and `string` modules.',
        'Define allowed characters.',
        'Use `random.choice()` in a loop.',
        'Print the generated output.',
      ],
      'code': "import random\npassword = ''.join(random.choice(chars) for _ in range(12))",
    },
    {
      'tech': 'Python',
      'title': 'Basic Data Analyzer',
      'difficulty': 'Intermediate',
      'goal': 'Load a CSV file and print basic statistics using Pandas.',
      'steps': [
        'Install `pandas` using pip.',
        'Import pandas as `pd`.',
        'Use `pd.read_csv()` to load data.',
      ],
      'code': "import pandas as pd\ndf = pd.read_csv('data.csv')\nprint(df.describe())",
    },
    {
      'tech': 'Web Dev',
      'title': 'Glassmorphism Login UI',
      'difficulty': 'Intermediate',
      'goal': 'Build a modern login screen using CSS Backdrop Filter.',
      'steps': [
        'Use `backdrop-filter: blur(10px)`.',
        'Apply semi-transparent backgrounds.',
        'Add subtle border gradients.',
        'Ensure responsiveness.',
      ],
      'code': '.card { backdrop-filter: blur(10px); background: rgba(255, 255, 255, 0.1); }',
    },
    {
      'tech': 'React',
      'title': 'To-Do Component',
      'difficulty': 'Beginner',
      'goal': 'Manage a list of tasks using React hooks.',
      'steps': [
        'Setup state with `useState([])`.',
        'Handle input changes.',
        'Map lists to JSX elements.',
      ],
      'code': 'const [tasks, setTasks] = useState([]);',
    },
    {
      'tech': 'C++',
      'title': 'Bank System Logic',
      'difficulty': 'Intermediate',
      'goal': 'Create a simple class-based system for deposits and balance.',
      'steps': [
        'Define a `Project` or `Account` class.',
        'Manage private balance variable.',
        'Use `cin` and `cout` for operation menus.',
      ],
      'code': 'class Account { double balance; public: void deposit(double m) { balance += m; } };',
    },
    {
      'tech': 'Java',
      'title': 'Number Guessing Game',
      'difficulty': 'Beginner',
      'goal': 'A basic game where the user guesses a random number.',
      'steps': [
          'Use `java.util.Random` to pick a number.',
          'Take user input with `Scanner`.',
          'Check if guess is too high, low, or correct.',
          'Loop until found.',
      ],
      'code': 'Random rand = new Random();\nint target = rand.nextInt(100);',
    },
    {
      'tech': 'Next.js',
      'title': 'Server Component Fetch',
      'difficulty': 'Intermediate',
      'goal': 'Fetch data from an API using React Server Components.',
      'steps': [
          'Create an `async` functional component.',
          'Use `await fetch()` directly in the component body.',
          'Render the fetched data as JSX.',
      ],
      'code': "async function Page() {\n  const res = await fetch('https://api.example.com/data');\n  const data = await res.json();\n  return <div>{data.title}</div>;\n}",
    },
    {
      'tech': 'Go',
      'title': 'Simple HTTP Server',
      'difficulty': 'Beginner',
      'goal': 'Setup a basic Go web server that responds with "Hello".',
      'steps': [
          'Import `net/http`.',
          'Define a handler function.',
          'Register the handler and call `http.ListenAndServe`.',
      ],
      'code': 'func main() {\n  http.HandleFunc("/", handler)\n  http.ListenAndServe(":8080", nil)\n}',
    },
    {
       'tech': 'Flutter',
       'title': 'AI Image Generator UI',
       'difficulty': 'Expert',
       'goal': 'Create a high-end UI for an AI image generation tool.',
       'steps': [
           'Use `CustomPaint` for unique backgrounds.',
           'Implement shimmering loading states.',
           'Add glassmorphic prompt input bars.',
       ],
       'code': 'BackdropFilter(filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10));',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final filteredProjects = _allProjects.where((p) => p['tech'] == _selectedTech).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        title: Text(
          'Mini Project Hub 🛠️', 
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF7AEAFF)),
      ),
      body: TechBackground(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${t.appTitle} 🚀',
                style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
              ).animate().fadeIn().slideX(),
              const SizedBox(height: 10),
              const Text(
                'Choose a technology and start building mini projects step-by-step.',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 20),
              
              // Tech Selector
              SizedBox(
                height: 48,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _technologies.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final tech = _technologies[index];
                    final isSelected = _selectedTech == tech;
                    return ChoiceChip(
                      label: Text(tech, style: TextStyle(color: isSelected ? Colors.black : Colors.white)),
                      selected: isSelected,
                      onSelected: (_) => setState(() => _selectedTech = tech),
                      selectedColor: const Color(0xFF7AEAFF),
                      backgroundColor: Colors.white10,
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 10),
              // Search Bar
              TextField(
                onChanged: (val) => setState(() => _projectSearchQuery = val.toLowerCase()),
                style: const TextStyle(color: Colors.white, fontFamily: 'monospace'),
                decoration: InputDecoration(
                  hintText: 'Search projects...',
                  hintStyle: const TextStyle(color: Colors.white24),
                  prefixIcon: const Icon(Icons.search, color: Color(0xFF7AEAFF), size: 20),
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.05),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
              ),
              
              const SizedBox(height: 20),
              
              Expanded(
                child: filteredProjects.isEmpty 
                  ? Center(child: Text(t.noResults, style: const TextStyle(color: Colors.grey)))
                  : ListView.builder(
                    itemCount: filteredProjects.length,
                    itemBuilder: (context, index) {
                      final project = filteredProjects[index];
                      // Apply title/goal search filter
                      if (_projectSearchQuery.isNotEmpty && 
                          !project['title'].toLowerCase().contains(_projectSearchQuery) &&
                          !project['goal'].toLowerCase().contains(_projectSearchQuery)) {
                        return const SizedBox.shrink();
                      }
                      return _ProjectCard(project: project);
                    },
                  ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final Map<String, dynamic> project;
  const _ProjectCard({required this.project});

  void _copyToClipboard(BuildContext context, String code) {
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.copy_all_rounded, color: Colors.white, size: 20),
            SizedBox(width: 12),
            Text('Code copied to clipboard!', style: TextStyle(fontFamily: 'monospace')),
          ],
        ),
        backgroundColor: const Color(0xFF00B4D8),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  project['title'], 
                  style: const TextStyle(color: Color(0xFF7AEAFF), fontSize: 18, fontWeight: FontWeight.bold)
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.2), 
                  borderRadius: BorderRadius.circular(8)
                ),
                child: Text(project['difficulty'], style: const TextStyle(color: Colors.blue, fontSize: 10)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(project['goal'], style: const TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 12),
          const Text('Recommended Steps:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
          const SizedBox(height: 6),
          ...(project['steps'] as List<String>).map((step) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                const Icon(Icons.check_circle_outline, size: 14, color: Colors.green),
                const SizedBox(width: 8),
                Expanded(child: Text(step, style: const TextStyle(color: Colors.white60, fontSize: 12))),
              ],
            ),
          )),
          const SizedBox(height: 12),
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(10, 10, 45, 10),
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(8)),
                child: Text(
                  project['code'], 
                  style: const TextStyle(color: Colors.orangeAccent, fontSize: 11, fontFamily: 'monospace')
                ),
              ),
              Positioned(
                right: 4,
                top: 4,
                child: IconButton(
                  icon: const Icon(Icons.copy_rounded, color: Color(0xFF7AEAFF), size: 18),
                  onPressed: () => _copyToClipboard(context, project['code']),
                  tooltip: 'Copy Code',
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms).scale();
  }
}
