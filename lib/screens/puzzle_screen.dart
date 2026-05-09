import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_localizations.dart';
import '../widgets/tech_background.dart';

class PuzzleScreen extends StatefulWidget {
  const PuzzleScreen({super.key});

  @override
  State<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen> {
  String _selectedTech = 'Flutter';
  final List<String> _technologies = ['Flutter', 'Python', 'Web', 'Database'];

  final Map<String, List<Map<String, String>>> _puzzlesByTech = {
    'Flutter': [
      {
        'word': 'FLUTTER',
        'hint': 'A popular UI toolkit for building natively compiled apps.',
      },
      {
        'word': 'DART',
        'hint': 'The programming language used to write Flutter apps.',
      },
      {
        'word': 'FIREBASE',
        'hint': 'A Google platform for mobile and web development.',
      },
      {'word': 'WIDGET', 'hint': 'Everything in Flutter is a...'},
      {'word': 'STATE', 'hint': 'Data that can change over time in your app.'},
      {'word': 'STREAM', 'hint': 'A source of asynchronous data events.'},
      {
        'word': 'SCAFFOLD',
        'hint': 'Basic material design visual layout structure.',
      },
      {'word': 'HOTRELOAD', 'hint': 'Feature to see changes instantly.'},
      {'word': 'NAVIGATOR', 'hint': 'Manages a stack of Route objects.'},
      {'word': 'CONTEXT', 'hint': 'A handle to the location of a widget.'},
      {
        'word': 'STATELESS',
        'hint': 'A widget that does not require mutable state.',
      },
      {
        'word': 'CONTAINER',
        'hint': 'A convenience widget for styling and layout.',
      },
    ],
    'Python': [
      {'word': 'PYTHON', 'hint': 'A versatile language for AI and scripts.'},
      {'word': 'PANDAS', 'hint': 'Library for data manipulation and analysis.'},
      {'word': 'DJANGO', 'hint': 'A high-level Python web framework.'},
      {
        'word': 'PICKLE',
        'hint': 'Module used for serializing and de-serializing objects.',
      },
      {'word': 'LAMBDA', 'hint': 'An anonymous inline function.'},
      {
        'word': 'PYTORCH',
        'hint': 'Machine learning framework based on the Torch library.',
      },
    ],
    'Web': [
      {'word': 'HTML', 'hint': 'Standard markup language for web browsers.'},
      {'word': 'CSS', 'hint': 'Styles the presentation of a document.'},
      {
        'word': 'JAVASCRIPT',
        'hint': 'Language that enables interactive web pages.',
      },
      {
        'word': 'REACT',
        'hint': 'A JavaScript library for building user interfaces.',
      },
      {'word': 'JSON', 'hint': 'Lightweight data-interchange format.'},
      {'word': 'ANGULAR', 'hint': 'Development platform, built on TypeScript.'},
    ],
    'Database': [
      {'word': 'SQL', 'hint': 'Language for managing database data.'},
      {'word': 'POSTGRES', 'hint': 'Open source object-relational database.'},
      {'word': 'MONGODB', 'hint': 'A popular NoSQL database.'},
      {'word': 'INDEX', 'hint': 'Speeds up the retrieval of data.'},
      {'word': 'FIREBASE', 'hint': 'Google backend-as-a-service platform.'},
      {'word': 'REDIS', 'hint': 'In-memory data structure store.'},
    ],
  };

  late String _currentWord;
  late String _currentHint;
  late List<String> _shuffledLetters;
  List<String> _userSelection = [];
  int _score = 0;
  int _level = 1;
  bool _isFinished = false;

  @override
  void initState() {
    super.initState();
    _loadProgress();
    _startNewLevel();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _score = prefs.getInt('puzzle_score') ?? 0;
        _level = prefs.getInt('puzzle_level') ?? 1;
      });
    }
  }

  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('puzzle_score', _score);
    await prefs.setInt('puzzle_level', _level);
  }

  void _startNewLevel() {
    final random = Random();
    final techPuzzles = _puzzlesByTech[_selectedTech]!;
    final puzzle = techPuzzles[random.nextInt(techPuzzles.length)];
    _currentWord = puzzle['word']!;
    _currentHint = puzzle['hint']!;

    // Shuffle letters
    List<String> letters = _currentWord.split('');
    letters.shuffle();

    // If by chance it's already Correct, shuffle again
    if (letters.join('') == _currentWord && letters.length > 1) {
      letters.shuffle();
    }

    setState(() {
      _shuffledLetters = letters;
      _userSelection = List.filled(_currentWord.length, '');
      _isFinished = false;
    });
  }

  void _onLetterTap(int index, String letter) {
    if (_isFinished) return;

    setState(() {
      // Find first empty slot in user selection
      int emptyIndex = _userSelection.indexOf('');
      if (emptyIndex != -1) {
        _userSelection[emptyIndex] = letter;
        _shuffledLetters[index] = ''; // Hide from available

        // Check if finished
        if (!_userSelection.contains('')) {
          _checkResult();
        }
      }
    });
  }

  void _checkResult() {
    if (_userSelection.join('') == _currentWord) {
      setState(() {
        _score += 10;
        _isFinished = true;
      });
      _saveProgress();

      // Delay before next level
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) {
          setState(() {
            _level++;
            _startNewLevel();
          });
        }
      });
    } else {
      // Wrong selection - Reset
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Wrong order! Try again.',
            style: TextStyle(fontFamily: 'monospace'),
          ),
          backgroundColor: Colors.redAccent,
          duration: Duration(milliseconds: 800),
        ),
      );
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) _resetCurrentLevel();
      });
    }
  }

  void _resetCurrentLevel() {
    List<String> letters = _currentWord.split('');
    letters.shuffle();
    setState(() {
      _shuffledLetters = letters;
      _userSelection = List.filled(_currentWord.length, '');
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        title: Text(
          t.puzzleZone, // 🚩 Localized title
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF7AEAFF)),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                'Score: $_score',
                style: const TextStyle(
                  color: Color(0xFF7AEAFF),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
      body: TechBackground(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Tech Selector
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _technologies.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final tech = _technologies[index];
                    final isSelected = _selectedTech == tech;
                    return ChoiceChip(
                      label: Text(
                        tech,
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.white,
                          fontSize: 12,
                        ),
                      ),
                      selected: isSelected,
                      onSelected: (_) {
                        setState(() {
                          _selectedTech = tech;
                          _level = 1;
                          _score = 0;
                          _startNewLevel();
                        });
                      },
                      selectedColor: const Color(0xFF7AEAFF),
                      backgroundColor: Colors.white10,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              Text(
                'Level $_level',
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 14,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white12),
                ),
                child: Text(
                  _currentHint,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.4,
                  ),
                ),
              ),
              const Spacer(),

              // User Selection Row (Scrollable to prevent overflow)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_userSelection.length, (index) {
                    return Container(
                          width: 45,
                          height: 45,
                          margin: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: _isFinished
                                ? Colors.green.withValues(alpha: 0.3)
                                : Colors.blue.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: _isFinished
                                  ? Colors.green
                                  : const Color(0xFF7AEAFF),
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              _userSelection[index],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        )
                        .animate(
                          target: _userSelection[index].isNotEmpty ? 1 : 0,
                        )
                        .scale(
                          begin: const Offset(0.8, 0.8),
                          end: const Offset(1, 1),
                        );
                  }),
                ),
              ),

              const SizedBox(height: 40),

              // Shuffled Letters Grid
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: List.generate(_shuffledLetters.length, (index) {
                  final letter = _shuffledLetters[index];
                  if (letter == '')
                    return const SizedBox(width: 50, height: 50);

                  return InkWell(
                    onTap: () => _onLetterTap(index, letter),
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF7AEAFF), Color(0xFF00B4D8)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF7AEAFF,
                            ).withValues(alpha: 0.3),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          letter,
                          style: const TextStyle(
                            color: Color(0xFF0D1B2A),
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ).animate().fadeIn(delay: (index * 50).ms).scale();
                }),
              ),

              const Spacer(),

              ElevatedButton.icon(
                onPressed: _resetCurrentLevel,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white12,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                icon: const Icon(Icons.refresh_rounded),
                label: Text(t.reset), // 🚩 Localized reset
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
